import 'package:hive_ce/hive.dart';

class HiveManager {
  HiveManager._();

  static const String settingsBox = 'settingsBox';
  static const String portofolioBox = 'portofolioBox';
  static const String walletsBox = 'watchedWalletsBox';

  static const List<String> _boxNames = [
    settingsBox,
    portofolioBox,
    walletsBox,
  ];

  static Future<void> init(String path) async {
    Hive.init(path);
    for (final name in _boxNames) {
      await _open(name);
    }
  }

  static Future<Box<dynamic>> _open(String name) async {
    if (Hive.isBoxOpen(name)) {
      return Hive.box(name);
    }
    return Hive.openBox(name);
  }

  static Box<dynamic>? _opened(String name) {
    return Hive.isBoxOpen(name) ? Hive.box(name) : null;
  }

  static bool? readBool(String boxName, String key) {
    final value = _opened(boxName)?.get(key);
    return value is bool ? value : null;
  }

  static Future<Object?> read(String boxName, String key) async {
    final box = await _open(boxName);
    return box.get(key);
  }

  static Future<void> write(String boxName, String key, Object? value) async {
    final box = await _open(boxName);
    await box.put(key, value);
  }

  static Future<List<Map<String, dynamic>>> readMapList(
    String boxName,
    String key,
  ) async {
    final stored = await read(boxName, key);
    return _toMapList(stored);
  }

  static Future<void> writeMapList(
    String boxName,
    String key,
    List<Map<String, dynamic>> values,
  ) {
    return write(boxName, key, values);
  }

  static List<Map<String, dynamic>> _toMapList(Object? stored) {
    if (stored is! List) {
      return const [];
    }
    return stored.whereType<Map>().map(Map<String, dynamic>.from).toList();
  }
}
