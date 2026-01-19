class Todo {
  final int? id;
  final String name;
  bool isDone;
  final DateTime? dueDate; // 👈 เพิ่มวันที่

  Todo({this.id, required this.name, required this.isDone, this.dueDate});

  // สำหรับ database
  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      id: map['id'],
      name: map['name'],
      isDone: map['isDone'] == 1,
      dueDate: map['dueDate'] != null ? DateTime.parse(map['dueDate']) : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'isDone': isDone ? 1 : 0,
      'dueDate': dueDate?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'Todo{id: $id, name: $name, isDone: $isDone, dueDate: $dueDate}';
  }
}
