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

  int get _doneCount => widget.vm.tasks.where((t) => t.done).length;
  int get _totalCount => widget.vm.tasks.length;

  void _add() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Введите текст задачи.')),
      );
      return;
    }

    widget.vm.addTask(text);
    _controller.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _pill(String text, {IconData? icon}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16),
            const SizedBox(width: 6),
          ],
          Text(
            text,
            style: Theme.of(context).textTheme.labelLarge,
          ),
        ],
      ),
    );
  }

  Widget _quoteCard(AppViewModel vm) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).colorScheme.primaryContainer,
            Theme.of(context).colorScheme.secondaryContainer,
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.format_quote, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: Text(
                  vm.quote ?? 'Загрузка цитаты...',
                  key: ValueKey(vm.quote ?? 'loading_quote'),
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(height: 1.35),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filledTonal(
              onPressed: vm.refreshQuote,
              icon: const Icon(Icons.refresh),
              tooltip: 'Обновить цитату',
            ),
          ],
        ),
      ),
    );
  }

  Widget _inputPanel() {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12),
        boxShadow: const [
          BoxShadow(
            blurRadius: 16,
            offset: Offset(0, 6),
            color: Color(0x14000000),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                onSubmitted: (_) => _add(),
                textInputAction: TextInputAction.done,
                maxLines: 1,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Новая задача',
                  hintText: 'Например: купить молоко',
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              onPressed: _add,
              icon: const Icon(Icons.add),
              tooltip: 'Добавить',
            ),
          ],
        ),
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.checklist, size: 62, color: Colors.black54),
            const SizedBox(height: 12),
            Text(
              'Список пуст',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Добавь первую задачу — и отметь выполненную галочкой.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.black54,
                    height: 1.35,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _taskList(AppViewModel vm) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 110),
      itemCount: vm.tasks.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, i) {
        final t = vm.tasks[i];

        return Dismissible(
          key: ValueKey('task_${i}_${t.title}'),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: Theme.of(context).colorScheme.errorContainer,
            ),
            child: Icon(
              Icons.delete_outline,
              color: Theme.of(context).colorScheme.onErrorContainer,
            ),
          ),
          onDismissed: (_) {
            vm.deleteTask(i);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Удалено: ${t.title}')),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.black12),
            ),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
              leading: Checkbox(
                value: t.done,
                onChanged: (v) => vm.toggleTask(i, v),
              ),
              title: Text(
                t.title,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      decoration:
                          t.done ? TextDecoration.lineThrough : null,
                    ),
              ),
              trailing: IconButton(
                onPressed: () => vm.deleteTask(i),
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Удалить',
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.vm;
    final progress = _totalCount == 0 ? 0.0 : (_doneCount / _totalCount);

    return Scaffold(
      
      appBar: AppBar(
        title: const Text('Задачи • UI v2'),
        centerTitle: false,
      ),
      body: vm.loading
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                // фон
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Theme.of(context).colorScheme.surface,
                        Theme.of(context).colorScheme.surfaceContainerHighest,
                      ],
                    ),
                  ),
                ),

                // контент
                SafeArea(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
                        child: _quoteCard(vm),
                      ),

                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                        child: Row(
                          children: [
                            _pill('$_doneCount/$_totalCount', icon: Icons.done),
                            const SizedBox(width: 10),
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: LinearProgressIndicator(
                                  value: progress,
                                  minHeight: 10,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            _pill(
                              _totalCount == 0
                                  ? '0%'
                                  : '${(progress * 100).round()}%',
                              icon: Icons.trending_up,
                            ),
                          ],
                        ),
                      ),

                      Expanded(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 220),
                          child: vm.tasks.isEmpty
                              ? _emptyState()
                              : _taskList(vm),
                        ),
                      ),
                    ],
                  ),
                ),

                // плавающая панель ввода
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: SafeArea(
                    top: false,
                    child: _inputPanel(),
                  ),
                ),
              ],
            ),
    );
  }
}