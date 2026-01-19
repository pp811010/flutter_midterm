import 'package:hive/hive.dart';

part 'todo.g.dart'; // ห้ามลบบรรทัดนี้

@HiveType(typeId: 1)
class Todo {
  @HiveField(0)
  int id;
  @HiveField(1)
  String location;
  @HiveField(2)
  String task;
  @HiveField(3)
  DateTime date;
  @HiveField(4)
  bool isDone;
  
  Todo({
    required this.id, 
    required this.location, 
    required this.task, 
    required this.date, 
    required this.isDone
  });

  @override
  String toString() => 'Todo(id: $id, task: $task, status: $isDone)';
}