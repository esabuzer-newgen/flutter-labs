import 'package:flutter/material.dart';

class StatsScreen extends StatelessWidget {
  final int total;
  final int done;
  final int percent;

  const StatsScreen({
    super.key,
    required this.total,
    required this.done,
    required this.percent,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Статистика')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _StatCard(
              title: 'Всего задач',
              value: '$total',
              icon: Icons.list_alt,
            ),
            const SizedBox(height: 12),
            _StatCard(
              title: 'Выполнено',
              value: '$done',
              icon: Icons.check_circle_outline,
            ),
            const SizedBox(height: 12),
            _StatCard(
              title: 'Процент выполнения',
              value: '$percent%',
              icon: Icons.percent,
            ),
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

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}