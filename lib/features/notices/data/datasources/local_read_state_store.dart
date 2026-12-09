import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Persists read flags locally so they survive an app restart, even though
/// the mock API itself is in-memory only.
class LocalReadStateStore {
  LocalReadStateStore(this._prefs);

  final SharedPreferences _prefs;
  static const _key = 'notice_read_flags_v1';

  Map<String, bool> readFlags() {
    final raw = _prefs.getString(_key);
    if (raw == null || raw.isEmpty) return const {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((key, value) => MapEntry(key, value == true));
    } on FormatException {
      return const {};
    }
  }

  Future<void> saveFlag(String id, bool isRead) async {
    final flags = {...readFlags(), id: isRead};
    await _prefs.setString(_key, jsonEncode(flags));
  }

  Future<void> saveAll(Iterable<String> ids, bool isRead) async {
    final flags = {...readFlags()};
    for (final id in ids) {
      flags[id] = isRead;
    }
    await _prefs.setString(_key, jsonEncode(flags));
  }
}
