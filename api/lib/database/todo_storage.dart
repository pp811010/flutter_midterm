import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo.dart';

class TodoStorage {
  static const String _key = 'todos';

  static Future<void> saveTodos(List<Todo> todos) async {
    final prefs = await SharedPreferences.getInstance();

    final List<Map<String, dynamic>> todoMaps = todos
        .map((todo) => todo.toMap())
        .toList();

    final String jsonString = jsonEncode(todoMaps);

    await prefs.setString(_key, jsonString);
  }

  // โหลด todos
  static Future<List<Todo>> loadTodos() async {
    final prefs = await SharedPreferences.getInstance();

    final String? jsonString = prefs.getString(_key);

    if (jsonString == null) {
      return [];
    }
    final List<dynamic> jsonList = jsonDecode(jsonString);
    return jsonList.map((json) => Todo.fromMap(json)).toList();
  }

  static Future<void> clearTodos() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
