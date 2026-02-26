class Task {
  final String title;
  final bool done;

  const Task({required this.title, required this.done});

  Task copyWith({String? title, bool? done}) =>
      Task(title: title ?? this.title, done: done ?? this.done);

  Map<String, dynamic> toJson() => {'title': title, 'done': done};

  factory Task.fromJson(Map<String, dynamic> json) => Task(
        title: (json['title'] as String?) ?? '',
        done: (json['done'] as bool?) ?? false,
      );
}