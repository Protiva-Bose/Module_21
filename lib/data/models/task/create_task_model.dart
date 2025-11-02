class Task {
  final String title;
  final String description;
  final String status;
  final String? email;
  final DateTime? createdDate;
  final String? id;

  Task({
    required this.title,
    required this.description,
    required this.status,
    this.email,
    this.createdDate,
    this.id,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      title: json['title'] as String,
      description: json['description'] as String,
      status: json['status'] as String,
      email: json['email'] as String?,
      createdDate: json['createdDate'] != null
          ? DateTime.parse(json['createdDate'] as String)
          : null,
      id: json['_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'title': title,
    'description': description,
    'status': status,
  };

  @override
  String toString() => 'Task{id: $id, title: $title, status: $status}';
}