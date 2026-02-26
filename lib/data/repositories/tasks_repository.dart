import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/task.dart';

class TasksRepository {
  static const _key = 'tasks_v1';

  Future<List<Task>> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    debugPrint('LOAD $_key rawLen=${raw?.length ?? 0}');
    if (raw == null || raw.isEmpty) return [];
    final list = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
    return list.map(Task.fromJson).toList();
  }

  Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonEncode(tasks.map((t) => t.toJson()).toList());
    final ok = await prefs.setString(_key, raw);
    debugPrint('SAVE $_key ok=$ok tasks=${tasks.length} rawLen=${raw.length}');
  }
}