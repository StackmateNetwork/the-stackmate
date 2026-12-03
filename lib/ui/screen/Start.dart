import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sats/cubit/access/app_unlock.dart';
import 'package:sats/cubit/master.dart';
import 'package:sats/pkg/extensions.dart';

/// The first screen: once the app is unlocked, opens the wallets, or wallet
/// creation when there is no seed yet.
class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  var _leaving = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _continueIfUnlocked(context.read<AppUnlockCubit>().state);
    });
  }

  Future<void> _continueIfUnlocked(AppUnlockState state) async {
    if (!state.isUnlocked || _leaving) return;
    _leaving = true;
    final masterKey = context.read<MasterKeyCubit>();
    await masterKey.init();
    if (!mounted) return;
    context.go(masterKey.state.key != null ? '/home' : '/add-wallet');
  }

  @override
  Widget build(BuildContext c) {
    return BlocListener<AppUnlockCubit, AppUnlockState>(
      listener: (_, state) => _continueIfUnlocked(state),
      child: Scaffold(
        body: Center(
          child: Image.asset('assets/icon/sm92.png', width: 400, height: 200),
        ),
        backgroundColor: c.colours.surface,
      ),
    );
  }
}
