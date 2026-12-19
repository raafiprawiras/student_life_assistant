/// Model data todo dari REST API eksternal (Bab 6).
class ExternalTodo {
  final int userId;
  final int id;
  final String title;
  final bool completed;

  const ExternalTodo({
    required this.userId,
    required this.id,
    required this.title,
    required this.completed,
  });

  factory ExternalTodo.fromJson(Map<String, dynamic> json) {
    return ExternalTodo(
      userId: json['userId'] as int,
      id: json['id'] as int,
      title: json['title'] as String,
      completed: json['completed'] as bool,
    );
  }
}
