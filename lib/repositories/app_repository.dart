import 'dart:convert';

import 'package:flutter_project/entities/group.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppRepository {
  static const String _storageKey = 'groups_data';

  Future<List<Group>> loadGroups() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(_storageKey);

    if (jsonString == null || jsonString.isEmpty) {
      return [];
    }

    try {
      final List<dynamic> decodedList = jsonDecode(jsonString);
      return decodedList
          .map((jsonItem) => Group.fromJson(jsonItem as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Ошибка при загрузке групп: $e');
      return [];
    }
  }

  Future<void> saveGroups(List<Group> groups) async {
    final prefs = await SharedPreferences.getInstance();

    final List<Map<String, dynamic>> jsonList = groups
        .map((group) => group.toJson())
        .toList();

    final String jsonString = jsonEncode(jsonList);
    await prefs.setString(_storageKey, jsonString);
  }
}
