import 'package:flutter/material.dart';
import '../view_models/app_view_model.dart';
import 'home_screen.dart';
import 'stats_screen.dart';

class MainShell extends StatefulWidget {
  final AppViewModel vm;
  const MainShell({super.key, required this.vm});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.vm,
      builder: (context, _) {
        final screens = [
          HomeScreen(vm: widget.vm),
          StatsScreen(vm: widget.vm),
        ];

        return Scaffold(
          body: screens[_index],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _index,
            onTap: (v) => setState(() => _index = v),
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.checklist), label: 'Задачи'),
              BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Статистика'),
            ],
          ),
        );
      },
    );
  }
}