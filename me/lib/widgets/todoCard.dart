import 'package:flutter/material.dart';
import 'package:me/models/todo.dart';

class ToDoCard extends StatelessWidget {
  final Todo todo;
  final Function(int) deleteitem;
  final Function(Todo) checktask;
  final Function(Todo, String) editTask;

  const ToDoCard({
    super.key,
    required this.todo,
    required this.deleteitem,
    required this.checktask,
    required this.editTask,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Checkbox(
            checkColor: Colors.black,
            shape: CircleBorder(),
            side: WidgetStateBorderSide.resolveWith(
              (states) => const BorderSide(
                color: Color.fromARGB(255, 247, 37, 5),
              ),
            ),
            fillColor: WidgetStatePropertyAll(
              const Color.fromARGB(54, 255, 33, 33),
            ),
            value: todo.isDone,
            onChanged: (_) {
              checktask(todo);
            },
          ),
          title: Text(todo.task, style: TextStyle( decoration: todo.isDone ? TextDecoration.lineThrough : TextDecoration.none,),),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () => _showEdit(context),
                icon: Icon(Icons.edit, color: Colors.blue),
              ),
              IconButton(
                onPressed: () => deleteitem(todo.id),
                icon: Icon(Icons.delete, color: Colors.red),
              ),
            ],
          ),
          subtitle: Text(todo.location),
        ),
        Divider(height: 1, thickness: 2, color: Colors.grey.shade300),
      ],
    );
  }

void _showEdit(BuildContext context) {
  TextEditingController editController = TextEditingController(text: todo.task);

  showDialog(
    context: context,
    builder: (BuildContext context) => AlertDialog(
      title: const Text('Edit Task'),
      content: TextField(
        controller: editController,
        autofocus: true,
        decoration: InputDecoration(
          hintText: "Edit your task",
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (editController.text.isNotEmpty) {
              editTask(todo, editController.text);
            }
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
          ),
          child: const Text('Save', style: TextStyle(color: Colors.white)),
        ),
      ],
    ),
  );  // ← ไม่มี .then() ไม่มี dispose เลย!
}
}