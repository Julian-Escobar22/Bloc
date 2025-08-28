class Task {
  final String id;
  final String title;
  final int priority; // 1=Alta, 2=Media, 3=Baja
  final bool done;

  const Task({
    required this.id,
    required this.title,
    required this.priority,
    required this.done,
  });

  Task copyWith({String? id, String? title, int? priority, bool? done}) => Task(
    id: id ?? this.id,
    title: title ?? this.title,
    priority: priority ?? this.priority,
    done: done ?? this.done,
  );
}
