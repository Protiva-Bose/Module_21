class Task {
  final String id;
  final String title;
  final String description;
  final String status;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['_id'] ?? json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      status: json['status'] ?? '',
    );
  }
}

class TaskListResponse {
  final List<Task> tasks;
  final String? message;

  TaskListResponse({required this.tasks, this.message});

  factory TaskListResponse.fromJson(Map<String, dynamic> json) {
    final List<dynamic> data = json['data'] ?? json['tasks'] ?? [];
    final tasks = data.map((item) => Task.fromJson(item)).toList();
    return TaskListResponse(
      tasks: tasks,
      message: json['message'],
    );
  }
}