import 'package:flutter/material.dart';
import 'main_shell.dart';

class HomeScreen extends StatefulWidget {
  final List<TaskItem> tasks;
  final void Function(String text) onAdd;
  final void Function(int index, bool? value) onToggle;
  final void Function(int index) onDelete;

  const HomeScreen({
    super.key,
    required this.tasks,
    required this.onAdd,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _controller = TextEditingController();

  void _handleAdd() {
    widget.onAdd(_controller.text);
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
    final tasks = widget.tasks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Spisok zada4'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Icon(Icons.format_quote),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '«Маленькие шаги каждый день дают большой результат.»',
                      ),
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
                    onSubmitted: (_) => _handleAdd(),
                    decoration: const InputDecoration(
                      labelText: 'Новая задача',
                      hintText: 'Введите текст задачи...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _handleAdd,
                  child: const Text('Добавить'),
                ),
              ],
            ),
          ),

          Expanded(
            child: tasks.isEmpty
                ? const Center(child: Text('Список пуст. Добавьте первую задачу.'))
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: tasks.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, i) {
                      final t = tasks[i];
                      return Card(
                        child: ListTile(
                          leading: Checkbox(
                            value: t.done,
                            onChanged: (v) => widget.onToggle(i, v),
                          ),
                          title: Text(
                            t.title,
                            style: TextStyle(
                              decoration: t.done ? TextDecoration.lineThrough : null,
                            ),
                          ),
                          trailing: IconButton(
                            onPressed: () => widget.onDelete(i),
                            icon: const Icon(Icons.delete_outline),
                            tooltip: 'Удалить',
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