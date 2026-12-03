import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sats/cubit/access/pin_policy.dart';
import 'package:sats/cubit/access/pin_service.dart';
import 'package:sats/cubit/logger.dart';

part 'pin_setting.freezed.dart';

enum PinSettingStatus {
  loading,

  /// A PIN is set: the current one is needed to change or remove it.
  unlock,

  /// Choosing what to do.
  settings,

  /// Entering a new PIN.
  choose,

  /// Entering the new PIN again.
  confirm,

  /// A seed has not passed its backup test, so no first PIN yet.
  backupRequired,

  /// Checking or saving a PIN.
  working,
  success,
  deleted,
  failure,
}

@freezed
abstract class PinSettingState with _$PinSettingState {
  const factory PinSettingState({
    @Default(PinSettingStatus.loading) PinSettingStatus status,
    @Default(false) bool hasPin,
    @Default('') String pin,
    @Default('') String confirmation,
    @Default([]) List<int> keyboard,
    @Default(true) bool obscure,
    @Default(0) int failedAttempts,
    @Default(0) int timeoutSeconds,
    @Default(false) bool showError,
    @Default(false) bool showMismatch,
    @Default('') String error,
  }) = _PinSettingState;

  const PinSettingState._();

  /// The digits being typed on the current step.
  String get entry => status == PinSettingStatus.confirm ? confirmation : pin;

  bool get isEntering =>
      status == PinSettingStatus.unlock ||
      status == PinSettingStatus.choose ||
      status == PinSettingStatus.confirm;

  bool get canType =>
      isEntering && timeoutSeconds == 0 && entry.length < PinPolicy.maxLength;

  bool get canSubmit =>
      isEntering && timeoutSeconds == 0 && PinPolicy.isValid(entry);
}

/// Sets, changes and removes the app PIN.
class PinSettingCubit extends Cubit<PinSettingState> {
  PinSettingCubit(
    this._pins,
    this._logger, {
    required this.seedsBackedUp,
    required this.onPinChanged,
  }) : super(const PinSettingState()) {
    _init();
  }

  final PinService _pins;
  final Logger _logger;
  final Future<bool> Function() seedsBackedUp;
  final void Function() onPinChanged;
  final _countdown = Countdown();

  static const mismatchError = 'PINs do not match';
  static const saveError = 'Could not save your PIN. Please try again.';
  static const deleteError = 'Could not delete your PIN. Please try again.';
  static const loadError =
      'Unable to load security settings. Please restart the app.';

  Future<void> _init() async {
    try {
      final status = await _pins.status();
      emit(
        PinSettingState(
          status: status.hasPin
              ? PinSettingStatus.unlock
              : PinSettingStatus.settings,
          hasPin: status.hasPin,
          keyboard: PinPolicy.shuffledDigits(),
          failedAttempts: status.failedAttempts,
        ),
      );
      _startCountdown(status.cooldown);
    } catch (e, s) {
      _fail(loadError, e, s, 'init');
    }
  }

  void digitAdded(int digit) {
    if (!state.canType) return;
    emit(
      state.status == PinSettingStatus.confirm
          ? state.copyWith(confirmation: state.confirmation + '$digit')
          : state.copyWith(pin: state.pin + '$digit', showError: false),
    );
  }

  void digitRemoved() {
    if (!state.isEntering) return;
    String drop(String s) => s.isEmpty ? s : s.substring(0, s.length - 1);
    emit(
      state.status == PinSettingStatus.confirm
          ? state.copyWith(confirmation: drop(state.confirmation))
          : state.copyWith(pin: drop(state.pin)),
    );
  }

  void obscureToggled() => emit(state.copyWith(obscure: !state.obscure));

  /// Checks the current PIN before showing the settings.
  Future<void> unlockSubmitted() async {
    if (state.status != PinSettingStatus.unlock || !state.canSubmit) return;
    final pin = state.pin;
    emit(state.copyWith(status: PinSettingStatus.working, pin: ''));
    try {
      switch (await _pins.check(pin)) {
        case PinAccepted():
          emit(
            state.copyWith(
              status: PinSettingStatus.settings,
              failedAttempts: 0,
              showError: false,
            ),
          );
        case PinRejected(:final failedAttempts, :final cooldown):
          emit(
            state.copyWith(
              status: PinSettingStatus.unlock,
              failedAttempts: failedAttempts,
              showError: true,
            ),
          );
          _startCountdown(cooldown);
        case PinCoolingDown(:final failedAttempts, :final remaining):
          emit(
            state.copyWith(
              status: PinSettingStatus.unlock,
              failedAttempts: failedAttempts,
            ),
          );
          _startCountdown(remaining);
      }
    } catch (e, s) {
      _fail('Unable to verify your PIN. Please try again.', e, s, 'unlock');
    }
  }

  /// Starts choosing a new PIN. A first PIN needs every seed backed up.
  Future<void> createStarted() async {
    if (state.status != PinSettingStatus.settings &&
        state.status != PinSettingStatus.backupRequired) {
      return;
    }
    try {
      if (!state.hasPin && !await seedsBackedUp()) {
        emit(state.copyWith(status: PinSettingStatus.backupRequired));
        return;
      }
      emit(
        state.copyWith(
          status: PinSettingStatus.choose,
          pin: '',
          confirmation: '',
          showMismatch: false,
          keyboard: PinPolicy.shuffledDigits(),
        ),
      );
    } catch (e, s) {
      _fail(loadError, e, s, 'createStarted');
    }
  }

  void pinChosen() {
    if (state.status != PinSettingStatus.choose || !state.canSubmit) return;
    emit(
      state.copyWith(
        status: PinSettingStatus.confirm,
        confirmation: '',
        showMismatch: false,
      ),
    );
  }

  Future<void> pinConfirmed() async {
    if (state.status != PinSettingStatus.confirm || !state.canSubmit) return;
    if (state.confirmation != state.pin) {
      // Start over: nothing is saved until both entries match.
      emit(
        state.copyWith(
          status: PinSettingStatus.choose,
          pin: '',
          confirmation: '',
          showMismatch: true,
        ),
      );
      return;
    }
    final pin = state.pin;
    emit(
      state.copyWith(
        status: PinSettingStatus.working,
        pin: '',
        confirmation: '',
      ),
    );
    try {
      await _pins.set(pin);
      emit(state.copyWith(status: PinSettingStatus.success, hasPin: true));
      onPinChanged();
    } catch (e, s) {
      _fail(saveError, e, s, 'pinConfirmed');
    }
  }

  Future<void> deleteRequested() async {
    if (state.status != PinSettingStatus.settings || !state.hasPin) return;
    emit(state.copyWith(status: PinSettingStatus.working));
    try {
      await _pins.remove();
      emit(state.copyWith(status: PinSettingStatus.deleted, hasPin: false));
      onPinChanged();
    } catch (e, s) {
      _fail(deleteError, e, s, 'deleteRequested');
    }
  }

  /// Leaves choosing or confirming, back to the settings.
  void cancelled() {
    if (state.status != PinSettingStatus.choose &&
        state.status != PinSettingStatus.confirm &&
        state.status != PinSettingStatus.backupRequired) {
      return;
    }
    emit(
      state.copyWith(
        status: PinSettingStatus.settings,
        pin: '',
        confirmation: '',
        showMismatch: false,
      ),
    );
  }

  void _fail(String message, Object e, StackTrace s, String where) {
    _logger.logException(e, 'PinSettingCubit.$where', s);
    emit(
      state.copyWith(
        status: PinSettingStatus.failure,
        error: message,
        pin: '',
        confirmation: '',
      ),
    );
  }

  void _startCountdown(Duration wait) {
    final seconds = (wait.inMilliseconds / 1000).ceil();
    emit(state.copyWith(timeoutSeconds: seconds));
    _countdown.start(seconds, (left) {
      if (!isClosed) emit(state.copyWith(timeoutSeconds: left));
    });
  }

  @override
  Future<void> close() {
    _countdown.cancel();
    return super.close();
  }
}
