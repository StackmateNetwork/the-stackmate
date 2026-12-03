import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sats/pkg/extensions.dart';
import 'package:sats/ui/component/Settings/BitcoinUnit.dart';
import 'package:sats/ui/component/Settings/Incognito.dart';
import 'package:sats/ui/component/Settings/PinCode.dart';
import 'package:sats/ui/component/Settings/SelectNetwork.dart';
import 'package:sats/ui/component/Settings/SelectNode.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext c) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings').animate(delay: 200.ms).fadeIn().slideX(),
        leading: Builder(
          builder: (BuildContext context) {
            return BackButton(
              onPressed: () {
                context.pop();
              },
            ).animate(delay: 200.ms).fadeIn().slideX();
          },
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(
                height: 24,
              ),
              const SelectNode(),
              const SizedBox(height: 8),
              const SelectNetwork(),
              const SizedBox(height: 8),
              const SetBitcoinUnit(),
              const SizedBox(height: 8),
              const SetIncognito(),
              const SizedBox(height: 8),
              const SetPinCode(),
              const SizedBox(height: 18),
              SizedBox(
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: c.colours.surface,
                    backgroundColor: c.colours.primary,
                  ),
                  onPressed: () => Navigator.of(c).pop(),
                  child: const Text('DONE'),
                ),
              ),
            ],
          ),
        ).animate(delay: 200.ms).fadeIn(),
      ),
    );
  }
}
