import 'package:flutter/material.dart';
import '../view_models/app_view_model.dart';

class HomeScreen extends StatefulWidget {
  final AppViewModel vm;
  const HomeScreen({super.key, required this.vm});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _controller = TextEditingController();

  void _add() {
    widget.vm.addTask(_controller.text);
    _controller.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.vm;

    if (vm.loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Spisok zada4')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.format_quote),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(vm.quote ?? 'Загрузка цитаты...'),
                    ),
                    IconButton(
                      onPressed: () => vm.refreshQuote(),
                      icon: const Icon(Icons.refresh),
                      tooltip: 'Обновить цитату',
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onSubmitted: (_) => _add(),
                    decoration: const InputDecoration(
                      labelText: 'Новая задача',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _add, child: const Text('Добавить')),
              ],
            ),
          ),
          Expanded(
            child: vm.tasks.isEmpty
                ? const Center(child: Text('Список пуст.'))
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: vm.tasks.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, i) {
                      final t = vm.tasks[i];
                      return Card(
                        child: ListTile(
                          leading: Checkbox(
                            value: t.done,
                            onChanged: (v) => vm.toggleTask(i, v),
                          ),
                          title: Text(
                            t.title,
                            style: TextStyle(
                              decoration: t.done ? TextDecoration.lineThrough : null,
                            ),
                          ),
                          trailing: IconButton(
                            onPressed: () => vm.deleteTask(i),
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}