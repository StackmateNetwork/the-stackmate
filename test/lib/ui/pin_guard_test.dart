import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sats/cubit/access/app_unlock.dart';
import 'package:sats/cubit/access/pin_service.dart';
import 'package:sats/cubit/logger.dart';
import 'package:sats/main.dart';

import '../cubit/access/fakes.dart';

class _MockLogger extends Mock implements Logger {}

void main() {
  Future<AppUnlockCubit> pumpApp(
    WidgetTester tester,
    String initialLocation, {
    required bool withPin,
  }) async {
    final pins = PinService(MemoryPinStore(), LegacyStore());
    late AppUnlockCubit cubit;
    await tester.runAsync(() async {
      if (withPin) await pins.set('1234');
      cubit = AppUnlockCubit(pins, _MockLogger());
      await cubit.start();
    });
    final router = GoRouter(
      initialLocation: initialLocation,
      redirect: pinGuard,
      routes: [
        GoRoute(path: '/', builder: (_, _) => const Text('start')),
        GoRoute(path: unlockPath, builder: (_, _) => const Text('unlock')),
        GoRoute(path: '/home', builder: (_, _) => const Text('home')),
      ],
    );
    await tester.pumpWidget(
      BlocProvider.value(
        value: cubit,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();
    addTearDown(cubit.close);
    return cubit;
  }

  testWidgets('a locked app redirects deep links to the start', (t) async {
    await pumpApp(t, '/home', withPin: true);
    expect(find.text('start'), findsOneWidget);
    expect(find.text('home'), findsNothing);
  });

  testWidgets('the unlock screen is reachable while locked', (t) async {
    await pumpApp(t, unlockPath, withPin: true);
    expect(find.text('unlock'), findsOneWidget);
  });

  testWidgets('without a PIN every screen is open', (t) async {
    await pumpApp(t, '/home', withPin: false);
    expect(find.text('home'), findsOneWidget);
  });
}
