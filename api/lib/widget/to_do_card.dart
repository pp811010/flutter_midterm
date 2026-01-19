import 'package:flutter/material.dart';
import '../models/todo.dart';
import 'edit_todo_dialog.dart'; // 👈 import dialog

class ToDoCard extends StatelessWidget {
  final Todo todo;
  final Function deleteToDo;
  final Function changeIsDone;
  final Function(Todo) editToDo; // 👈 เพิ่ม callback สำหรับแก้ไข

  const ToDoCard({
    super.key,
    required this.todo,
    required this.deleteToDo,
    required this.changeIsDone,
    required this.editToDo, // 👈 เพิ่มพารามิเตอร์
  });

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  Future<void> _showEditDialog(BuildContext context) async {
    final updatedTodo = await showDialog<Todo>(
      context: context,
      builder: (context) => EditTodoDialog(todo: todo),
    );

    if (updatedTodo != null) {
      editToDo(updatedTodo);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Checkbox(
          value: todo.isDone,
          onChanged: (_) {
            changeIsDone(todo);
          },
          shape: CircleBorder(),
          activeColor: Colors.blue,
        ),
        title: Text(
          todo.name,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            decoration: todo.isDone ? TextDecoration.lineThrough : null,
            color: todo.isDone ? Colors.grey : Colors.black87,
          ),
        ),
        subtitle: todo.dueDate != null
            ? Row(
                children: [
                  Icon(Icons.calendar_today, size: 14, color: Colors.blue[700]),
                  SizedBox(width: 4),
                  Text(
                    _formatDate(todo.dueDate!),
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blue[700],
                    ),
                  ),
                ],
              )
            : null,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(Icons.edit, color: Colors.amber),
              onPressed: () => _showEditDialog(context), // 👈 เรียก dialog
              tooltip: 'แก้ไข',
            ),
            IconButton(
              icon: Icon(Icons.delete_outline, color: Colors.red[400]),
              onPressed: () {
                deleteToDo(todo.id);
              },
              tooltip: 'ลบ',
            ),
          ],
        ),
      ),
    );
  }
}