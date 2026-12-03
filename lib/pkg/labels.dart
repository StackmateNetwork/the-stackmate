import 'dart:convert';

import 'package:hive_ce/hive_ce.dart';
import 'package:sats/model/label.dart';
import 'package:sats/pkg/interface/labels.dart';

/// Name of the encrypted Hive box holding labels (see `initializeHive`).
const labelsBoxName = 'labels';

/// Stores labels in a `Box<String>` under `<walletUid>|<type>|<ref>`, and
/// frozen coins under `<walletUid>#frozen|<outpoint>`.
class HiveLabelStore implements ILabelStore {
  HiveLabelStore([Box<String>? box]) : _box = box;

  final Box<String>? _box;

  Box<String> get _b => _box ?? Hive.box<String>(labelsBoxName);

  static String _key(String uid, LabelType type, String ref) =>
      '$uid|${labelKey(type, ref)}';

  static String _frozenPrefix(String uid) => '$uid#frozen|';

  Iterable<String> _keysWithPrefix(String prefix) =>
      _b.keys.cast<String>().where((k) => k.startsWith(prefix));

  @override
  String? get(String walletUid, LabelType type, String ref) =>
      _b.get(_key(walletUid, type, ref));

  @override
  Map<String, String> forWallet(String walletUid) {
    final prefix = '$walletUid|';
    return {
      for (final key in _keysWithPrefix(prefix))
        key.substring(prefix.length): _b.get(key)!,
    };
  }

  @override
  Future<void> set(
    String walletUid,
    LabelType type,
    String ref,
    String label,
  ) async {
    final key = _key(walletUid, type, ref);
    final clean = _clean(label);
    if (clean.isEmpty) {
      await _b.delete(key);
    } else {
      await _b.put(key, clean);
    }
  }

  @override
  Set<String> frozen(String walletUid) {
    final prefix = _frozenPrefix(walletUid);
    return {
      for (final k in _keysWithPrefix(prefix)) k.substring(prefix.length),
    };
  }

  @override
  Future<void> setFrozen(String walletUid, String outpoint, bool frozen) {
    final key = '${_frozenPrefix(walletUid)}$outpoint';
    return frozen ? _b.put(key, '') : _b.delete(key);
  }

  @override
  Future<void> deleteWallet(String walletUid) => _b.deleteAll([
    ..._keysWithPrefix('$walletUid|'),
    ..._keysWithPrefix(_frozenPrefix(walletUid)),
  ]);

  @override
  String exportBip329(String walletUid) {
    final frozen = this.frozen(walletUid);
    final lines = <String>[];
    for (final MapEntry(:key, :value) in forWallet(walletUid).entries) {
      final sep = key.indexOf('|');
      final type = key.substring(0, sep);
      final ref = key.substring(sep + 1);
      final isOutput = type == LabelType.output.name;
      lines.add(
        jsonEncode({
          'type': type,
          'ref': ref,
          'label': value,
          if (isOutput && frozen.remove(ref)) 'spendable': false,
        }),
      );
    }
    // Frozen coins without a label of their own.
    for (final ref in frozen) {
      lines.add(
        jsonEncode({
          'type': LabelType.output.name,
          'ref': ref,
          'spendable': false,
        }),
      );
    }
    lines.sort();
    return lines.join('\n');
  }

  @override
  Future<int> importBip329(String walletUid, String jsonLines) async {
    final labels = <String, String>{};
    final freeze = <String, bool>{};
    for (final line in const LineSplitter().convert(jsonLines)) {
      if (line.trim().isEmpty) continue;
      try {
        final record = jsonDecode(line);
        if (record is! Map<String, dynamic>) continue;
        final type = LabelType.fromBip329('${record['type']}');
        final ref = record['ref'];
        if (type == null || ref is! String || ref.isEmpty) continue;

        final spendable = record['spendable'];
        if (type == LabelType.output && spendable is bool) {
          freeze[ref] = !spendable;
        }
        final label = record['label'];
        if (label is String && _clean(label).isNotEmpty) {
          labels[_key(walletUid, type, ref)] = _clean(label);
        }
      } on FormatException {
        continue;
      }
    }
    await _b.putAll(labels);
    for (final MapEntry(:key, :value) in freeze.entries) {
      await setFrozen(walletUid, key, value);
    }
    return {
      ...labels.keys,
      for (final ref in freeze.keys) _key(walletUid, LabelType.output, ref),
    }.length;
  }

  static String _clean(String label) {
    final trimmed = label.trim();
    return trimmed.length > maxLabelLength
        ? trimmed.substring(0, maxLabelLength)
        : trimmed;
  }
}
