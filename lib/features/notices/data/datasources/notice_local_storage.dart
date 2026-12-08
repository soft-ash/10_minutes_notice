import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class NoticeLocalStorage {
  static const String _readFlagsKey = 'notice_read_flags_v1';

  Future<Map<String, bool>> loadReadFlags() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_readFlagsKey);
    if (raw == null || raw.isEmpty) return {};

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map((key, value) => MapEntry(key, value as bool));
  }

  Future<void> saveReadFlags(Map<String, bool> flags) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_readFlagsKey, jsonEncode(flags));
  }
}
