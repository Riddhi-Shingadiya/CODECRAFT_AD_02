import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/task.dart';

class StorageService {
  static const String key = "tasks";

  static Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> taskList =
    tasks.map((task) => jsonEncode(task.toMap())).toList();

    await prefs.setStringList(key, taskList);
  }

  static Future<List<Task>> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();

    List<String>? data = prefs.getStringList(key);

    if (data == null) return [];

    return data
        .map((item) => Task.fromMap(jsonDecode(item)))
        .toList();
  }
}