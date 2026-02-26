import 'package:flutter/material.dart';
import '../models/task.dart';
import '../data/repositories/tasks_repository.dart';
import '../data/services/quote_service.dart';

class AppViewModel extends ChangeNotifier {
  final TasksRepository _tasksRepo;
  final QuoteService _quoteService;

  AppViewModel(this._tasksRepo, this._quoteService);

  bool _loading = true;
  bool get loading => _loading;

  List<Task> _tasks = const [];
  List<Task> get tasks => _tasks;

  String? _quote;
  String? get quote => _quote;

  String? _error;
  String? get error => _error;

  Future<void> init() async {
    try {
      _loading = true;
      notifyListeners();

      final loaded = await _tasksRepo.loadTasks();
      _tasks = loaded.isEmpty
          ? [
              const Task(title: 'Сделать ЛР6', done: false),
              const Task(title: 'Добавить хранение задач', done: true),
            ]
          : loaded;

      // Параллельно загрузим цитату (если сеть сломана — просто покажем ошибку)
      try {
        _quote = await _quoteService.fetchRandomQuote();
      } catch (_) {
        _quote = 'Не удалось загрузить цитату.';
      }

      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> _persist() async {
    await _tasksRepo.saveTasks(_tasks);
  }

  Future<void> addTask(String text) async {
    final t = text.trim();
    if (t.isEmpty) return;
    _tasks = [Task(title: t, done: false), ..._tasks];
    notifyListeners();
    await _persist();
  }

  Future<void> toggleTask(int index, bool? value) async {
    final v = value ?? false;
    _tasks = [
      for (int i = 0; i < _tasks.length; i++)
        if (i == index) _tasks[i].copyWith(done: v) else _tasks[i]
    ];
    notifyListeners();
    await _persist();
  }

  Future<void> deleteTask(int index) async {
    final copy = [..._tasks]..removeAt(index);
    _tasks = copy;
    notifyListeners();
    await _persist();
  }

  int get total => _tasks.length;
  int get done => _tasks.where((t) => t.done).length;
  int get percent => total == 0 ? 0 : ((done / total) * 100).round();

  Future<void> refreshQuote() async {
    try {
      _quote = await _quoteService.fetchRandomQuote();
      notifyListeners();
    } catch (_) {
      _quote = 'Не удалось обновить цитату.';
      notifyListeners();
    }
  }
}