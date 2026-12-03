import 'dart:async';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:oktoast/oktoast.dart';
import 'package:sats/cubit/access/app_unlock.dart';
import 'package:sats/cubit/access/pin_policy.dart';
import 'package:sats/cubit/wallet/info.dart';
import 'package:sats/model/wallet.dart';
import 'package:sats/pkg/_locator.dart';
import 'package:sats/pkg/extensions.dart';
import 'package:sats/pkg/qr_scanner.dart';
import 'package:sats/pkg/storage.dart';
import 'package:sats/ui/cubits.dart';
import 'package:sats/ui/screen/AddWallet.dart';
import 'package:sats/ui/screen/BackupWallet.dart';
import 'package:sats/ui/screen/Logs.dart';
import 'package:sats/ui/screen/NewWallet/Derive.dart';
import 'package:sats/ui/screen/NewWallet/SeedGenerate.dart';
import 'package:sats/ui/screen/NewWallet/SeedImport.dart';
import 'package:sats/ui/screen/PinSettings.dart';
import 'package:sats/ui/screen/PinUnlock.dart';
import 'package:sats/ui/screen/Receive.dart';
import 'package:sats/ui/screen/Send.dart';
import 'package:sats/ui/screen/Settings.dart';
import 'package:sats/ui/screen/Start.dart';
import 'package:sats/ui/screen/WalletSingle.dart';
import 'package:sats/ui/screen/WalletsHome.dart';
import 'package:sats/ui/style.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeHive();
  setupDependencies(useDummies: false);
  FlutterError.onError = (details) {
    log(details.exceptionAsString(), stackTrace: details.stack);
  };
  runZonedGuarded(
    () => runApp(Stackmate()),
    (error, stackTrace) => log(error.toString(), stackTrace: stackTrace),
  );
}

/// Every screen but the start and unlock screens needs an unlocked app.
String? pinGuard(BuildContext context, GoRouterState state) {
  final location = state.matchedLocation;
  if (location == '/' || location == unlockPath) return null;
  final unlocked = context.read<AppUnlockCubit>().state.isUnlocked;
  return unlocked ? null : '/';
}

const unlockPath = '/unlock';

class Stackmate extends StatelessWidget {
  @override
  Widget build(BuildContext c) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);

    return Cubits(
      child: OKToast(
        duration: const Duration(milliseconds: 2000),
        position: ToastPosition.bottom,
        textStyle: c.fonts.bodySmall!.copyWith(color: c.colours.onSurface),
        child: MaterialApp.router(
          routeInformationParser: _router.routeInformationParser,
          routeInformationProvider: _router.routeInformationProvider,
          routerDelegate: _router.routerDelegate,
          builder: (context, child) {
            final mediaQueryData = MediaQuery.of(context);
            return MediaQuery(
              data: mediaQueryData.copyWith(
                textScaler: const TextScaler.linear(1.001),
              ),
              child: AppLock(router: _router, child: child!),
            );
          },
          debugShowCheckedModeBanner: false,
          theme: derivedTheme(mainTheme()),
        ),
      ),
    );
  }

  late final _router = GoRouter(
    navigatorKey: rootNavigatorKey,
    debugLogDiagnostics: kDebugMode,
    redirect: pinGuard,
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const StartScreen(),
      ),
      GoRoute(
        path: unlockPath,
        builder: (_, _) => const PinUnlockScreen(),
      ),
      GoRoute(
        path: '/pin-settings',
        builder: (_, _) => const PinSettingsScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (_, _) => const HomeScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (_, _) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/add-wallet',
        builder: (_, _) => const AddWalletScreen(),
      ),
      GoRoute(
        path: '/backup-master',
        builder: (_, _) => const BackupWalletScreen(),
      ),
      GoRoute(
        path: '/generate-seed',
        builder: (_, _) => const SeedGenerateScreen(),
      ),
      GoRoute(
        path: '/import-seed',
        builder: (_, _) => const SeedImportScreen(),
      ),
      GoRoute(
        path: '/derive-account',
        builder: (_, _) => const DeriveScreen(),
      ),
      GoRoute(
        path: '/wallet',
        builder: (_, state) =>
            WalletScreen(infoCubit: state.extra! as InfoCubit),
      ),
      GoRoute(
        path: '/receive',
        builder: (context, state) =>
            ReceiveScreen(wallet: state.extra! as Wallet),
      ),
      GoRoute(
        path: '/send',
        builder: (_, state) => WalletSendScreen(
          fromQr: false,
          wallet: state.extra! as Wallet,
        ),
      ),
      GoRoute(
        path: '/send-from-qr',
        builder: (_, state) => WalletSendScreen(
          fromQr: true,
          wallet: state.extra! as Wallet,
        ),
      ),
      GoRoute(
        path: '/logs',
        builder: (_, _) => const LogsScreen(),
      ),
    ],
    errorBuilder: (context, state) => Container(color: Colors.red),
  );
}

/// Shows the unlock screen whenever the app locks, on top of whatever is
/// open so nothing is lost, and locks the app after
/// [PinPolicy.backgroundLockDelay] in the background.
class AppLock extends StatefulWidget {
  const AppLock({super.key, required this.router, required this.child});

  final GoRouter router;
  final Widget child;

  @override
  State<AppLock> createState() => _AppLockState();
}

class _AppLockState extends State<AppLock> {
  late final AppLifecycleListener _lifecycle;
  DateTime? _backgroundedAt;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onHide: _backgrounded,
      onPause: _backgrounded,
      onResume: _resumed,
    );
    // The app may have locked before this listened.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final status = context.read<AppUnlockCubit>().state.status;
      if (status == UnlockStatus.locked) _showUnlock();
    });
  }

  void _backgrounded() => _backgroundedAt ??= DateTime.now();

  void _resumed() {
    final since = _backgroundedAt;
    _backgroundedAt = null;
    if (since == null) return;
    if (DateTime.now().difference(since) >= PinPolicy.backgroundLockDelay) {
      context.read<AppUnlockCubit>().lock();
    }
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _showUnlock() {
    final top = widget.router.routerDelegate.currentConfiguration.uri.path;
    if (top != unlockPath) widget.router.push(unlockPath);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppUnlockCubit, AppUnlockState>(
      listenWhen: (p, n) =>
          p.status != n.status && n.status == UnlockStatus.locked,
      listener: (_, _) => _showUnlock(),
      child: widget.child,
    );
  }
}
