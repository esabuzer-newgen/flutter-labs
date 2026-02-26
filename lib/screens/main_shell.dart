import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'stats_screen.dart';

class TaskItem {
  final String title;
  bool done;

  TaskItem({required this.title, this.done = false});
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  final List<TaskItem> _tasks = [
    TaskItem(title: 'Сделать ЛР по Flutter'),
    TaskItem(title: 'Прочитать документацию', done: true),
    TaskItem(title: 'Залить проект на GitHub'),
  ];

  void _addTask(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    setState(() => _tasks.insert(0, TaskItem(title: trimmed)));
  }

  void _toggleTask(int i, bool? v) {
    setState(() => _tasks[i].done = v ?? false);
  }

  void _deleteTask(int i) {
    setState(() => _tasks.removeAt(i));
  }

  void _goTo(int newIndex) {
    setState(() => _index = newIndex);
  }

  @override
  Widget build(BuildContext context) {
    final total = _tasks.length;
    final done = _tasks.where((t) => t.done).length;
    final percent = total == 0 ? 0 : (done / total * 100).round();

    final screens = [
      HomeScreen(
        tasks: _tasks,
        onAdd: _addTask,
        onToggle: _toggleTask,
        onDelete: _deleteTask,
      ),
      StatsScreen(
        total: total,
        done: done,
        percent: percent,
      ),
    ];

    return Scaffold(
      body: screens[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: _goTo,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.checklist),
            label: 'Задачи',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Статистика',
          ),
        ],
      ),
    );
  }
}