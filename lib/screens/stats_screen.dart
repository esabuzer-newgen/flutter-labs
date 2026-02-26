import 'package:flutter/material.dart';
import '../view_models/app_view_model.dart';

class StatsScreen extends StatelessWidget {
  final AppViewModel vm;
  const StatsScreen({super.key, required this.vm});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Статистика')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _StatCard(title: 'Всего задач', value: '${vm.total}', icon: Icons.list_alt),
            const SizedBox(height: 12),
            _StatCard(title: 'Выполнено', value: '${vm.done}', icon: Icons.check_circle_outline),
            const SizedBox(height: 12),
            _StatCard(title: 'Процент выполнения', value: '${vm.percent}%', icon: Icons.percent),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StatCard({required this.title, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
      ),
    );
  }
}