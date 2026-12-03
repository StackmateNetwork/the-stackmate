import 'package:material_ui/material_ui.dart';
import 'package:sats/cubit/wallet/info.dart';
import 'package:sats/model/label.dart';
import 'package:sats/pkg/extensions.dart';

/// Asks for a label for [ref] and saves it to the wallet. Saving an empty
/// label removes it.
Future<void> editLabel(
  BuildContext c, {
  required LabelType type,
  required String ref,
  required String title,
}) async {
  final cubit = c.read<InfoCubit>();
  final current = cubit.state.labelFor(type, ref) ?? '';
  final result = await showDialog<String>(
    context: c,
    builder: (_) => _LabelDialog(title: title, initial: current),
  );
  if (result == null || result.trim() == current) return;
  await cubit.setLabel(type, ref, result);
}

class _LabelDialog extends StatefulWidget {
  const _LabelDialog({required this.title, required this.initial});

  final String title;
  final String initial;

  @override
  State<_LabelDialog> createState() => _LabelDialogState();
}

class _LabelDialogState extends State<_LabelDialog> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext c) {
    return AlertDialog(
      backgroundColor: c.colours.surface,
      title: Text(
        widget.title,
        style: c.fonts.titleSmall!.copyWith(color: c.colours.onSurface),
      ),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: maxLabelLength,
        style: c.fonts.bodyMedium!.copyWith(color: c.colours.onSurface),
        decoration: const InputDecoration(hintText: 'e.g. Exchange withdrawal'),
        onSubmitted: (v) => Navigator.pop(c, v),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c),
          child: const Text('CANCEL'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(c, _controller.text),
          child: const Text('SAVE'),
        ),
      ],
    );
  }
}
