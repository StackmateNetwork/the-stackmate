import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sats/cubit/access/pin_policy.dart';
import 'package:sats/cubit/access/pin_service.dart';
import 'package:sats/cubit/logger.dart';

part 'app_unlock.freezed.dart';

enum UnlockStatus {
  /// Reading whether a PIN is set.
  checking,

  /// Waiting for the PIN.
  locked,

  /// Hashing the entered PIN.
  verifying,

  /// No PIN is set, or the right one was entered.
  unlocked,

  /// The PIN settings could not be read.
  failure,
}

@freezed
abstract class AppUnlockState with _$AppUnlockState {
  const factory AppUnlockState({
    @Default(UnlockStatus.checking) UnlockStatus status,
    @Default(false) bool hasPin,
    @Default('') String pin,
    @Default([]) List<int> keyboard,
    @Default(true) bool obscure,
    @Default(0) int failedAttempts,
    @Default(0) int timeoutSeconds,

    /// The last entry was wrong.
    @Default(false) bool showError,
  }) = _AppUnlockState;

  const AppUnlockState._();

  bool get isUnlocked => status == UnlockStatus.unlocked;

  bool get canType =>
      status == UnlockStatus.locked &&
      timeoutSeconds == 0 &&
      pin.length < PinPolicy.maxLength;

  bool get canSubmit =>
      status == UnlockStatus.locked &&
      timeoutSeconds == 0 &&
      PinPolicy.isValid(pin);
}

/// Locks the app behind the PIN, at launch and after time in background.
class AppUnlockCubit extends Cubit<AppUnlockState> {
  AppUnlockCubit(this._pins, this._logger) : super(const AppUnlockState());

  final PinService _pins;
  final Logger _logger;
  final _countdown = Countdown();

  /// Migrates an old plain-text PIN, then locks if a PIN is set.
  Future<void> start() async {
    try {
      await _pins.migrateLegacy();
    } catch (e, s) {
      _logger.logException(e, 'AppUnlockCubit.migrateLegacy', s);
    }
    await _lockIfPinSet();
  }

  Future<void> _lockIfPinSet() async {
    try {
      final status = await _pins.status();
      if (!status.hasPin) {
        emit(const AppUnlockState(status: UnlockStatus.unlocked));
        return;
      }
      emit(
        AppUnlockState(
          status: UnlockStatus.locked,
          hasPin: true,
          keyboard: PinPolicy.shuffledDigits(),
          failedAttempts: status.failedAttempts,
        ),
      );
      _startCountdown(status.cooldown);
    } catch (e, s) {
      _logger.logException(e, 'AppUnlockCubit.status', s);
      emit(const AppUnlockState(status: UnlockStatus.failure));
    }
  }

  /// Locks again, e.g. after time in background. Does nothing without a PIN.
  Future<void> lock() async {
    if (!state.isUnlocked || !state.hasPin) return;
    await _lockIfPinSet();
  }

  /// Picks up a PIN set or removed in settings, without locking.
  Future<void> pinChanged() async {
    try {
      final status = await _pins.status();
      emit(state.copyWith(hasPin: status.hasPin));
    } catch (e, s) {
      _logger.logException(e, 'AppUnlockCubit.pinChanged', s);
    }
  }

  void digitAdded(int digit) {
    if (!state.canType) return;
    emit(state.copyWith(pin: state.pin + '$digit', showError: false));
  }

  void digitRemoved() {
    if (state.pin.isEmpty || state.status != UnlockStatus.locked) return;
    emit(state.copyWith(pin: state.pin.substring(0, state.pin.length - 1)));
  }

  void obscureToggled() => emit(state.copyWith(obscure: !state.obscure));

  Future<void> submit() async {
    if (!state.canSubmit) return;
    final pin = state.pin;
    emit(state.copyWith(status: UnlockStatus.verifying, pin: ''));
    try {
      switch (await _pins.check(pin)) {
        case PinAccepted():
          _countdown.cancel();
          emit(
            state.copyWith(
              status: UnlockStatus.unlocked,
              failedAttempts: 0,
              showError: false,
            ),
          );
        case PinRejected(:final failedAttempts, :final cooldown):
          emit(
            state.copyWith(
              status: UnlockStatus.locked,
              failedAttempts: failedAttempts,
              showError: true,
            ),
          );
          _startCountdown(cooldown);
        case PinCoolingDown(:final failedAttempts, :final remaining):
          emit(
            state.copyWith(
              status: UnlockStatus.locked,
              failedAttempts: failedAttempts,
            ),
          );
          _startCountdown(remaining);
      }
    } catch (e, s) {
      _logger.logException(e, 'AppUnlockCubit.submit', s);
      emit(state.copyWith(status: UnlockStatus.failure));
    }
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
