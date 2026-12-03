import 'package:get_it/get_it.dart';
import 'package:sats/api/interface/libbitcoin.dart';
import 'package:sats/api/libbitcoin.dart';
import 'package:sats/cubit/access/pin_service.dart';
import 'package:sats/cubit/logger.dart';
import 'package:sats/pkg/clipboard.dart';
import 'package:sats/pkg/interface/clipboard.dart';
import 'package:sats/pkg/interface/labels.dart';
import 'package:sats/pkg/interface/launcher.dart';
import 'package:sats/pkg/interface/pin_store.dart';
import 'package:sats/pkg/interface/qr_scanner.dart';
import 'package:sats/pkg/interface/share.dart';
import 'package:sats/pkg/interface/storage.dart';
import 'package:sats/pkg/interface/vibrate.dart';
import 'package:sats/pkg/labels.dart';
import 'package:sats/pkg/launcher.dart';
import 'package:sats/pkg/pin_store.dart';
import 'package:sats/pkg/qr_scanner.dart';
import 'package:sats/pkg/secure-storage.dart';
import 'package:sats/pkg/share.dart';
import 'package:sats/pkg/storage.dart';
import 'package:sats/pkg/vibrate.dart';

GetIt locator = GetIt.instance;

void setupDependencies({required bool useDummies}) {
  if (useDummies) {
    locator.registerLazySingleton<SStorage>(() => SecureStorage());
    locator.registerLazySingleton<IStorage>(() => HiveStore());
    locator.registerLazySingleton<ILabelStore>(() => HiveLabelStore());
    locator.registerLazySingleton<IPinStore>(
      () => SecurePinStore(locator<SStorage>()),
    );
    locator.registerLazySingleton<PinService>(
      () => PinService(locator<IPinStore>(), locator<IStorage>()),
    );
    locator.registerLazySingleton<IClipBoard>(() => ClipBoard());
    locator.registerLazySingleton<IQrScanner>(() => QrScanner());
    locator.registerLazySingleton<IShare>(() => Sharer());
    locator.registerSingleton<ILauncher>(Launcher());
    locator.registerLazySingleton<IVibrate>(() => Vibrate());
    locator.registerLazySingleton<IStackMateBitcoin>(() => LibBitcoin());
  } else {
    locator.registerLazySingleton<SStorage>(() => SecureStorage());
    locator.registerLazySingleton<IShare>(() => Sharer());
    locator.registerLazySingleton<ILauncher>(() => Launcher());
    locator.registerLazySingleton<IClipBoard>(() => ClipBoard());
    locator.registerLazySingleton<IQrScanner>(() => QrScanner());
    locator.registerLazySingleton<IStorage>(() => HiveStore());
    locator.registerLazySingleton<ILabelStore>(() => HiveLabelStore());
    locator.registerLazySingleton<IPinStore>(
      () => SecurePinStore(locator<SStorage>()),
    );
    locator.registerLazySingleton<PinService>(
      () => PinService(locator<IPinStore>(), locator<IStorage>()),
    );
    locator.registerLazySingleton<IStackMateBitcoin>(() => LibBitcoin());
    locator.registerLazySingleton<IVibrate>(() => Vibrate());
  }

  final loggerCubit = Logger(locator<IClipBoard>());

  locator.registerLazySingleton<Logger>(() => loggerCubit);
}
