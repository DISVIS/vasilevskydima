class Task {
  int? id;
  String title;
  String description;
  DateTime dueDate;
  String category;

  Task({
    this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'dueDate': dueDate.toIso8601String(),
      'category': category,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      dueDate: DateTime.parse(map['dueDate']),
      category: map['category'],
    );
  }
}