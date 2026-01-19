import 'package:flutter/material.dart';
import '../models/to_do_list.dart';

class ToDoItem extends StatelessWidget {
  final ToDoList todo;
  final onToDoChange;
  final ondeleitem;
  final onEditItem;
  // final String date;
  // final Icon icon;

  const ToDoItem({
    super.key,
    required this.todo,
    required this.onToDoChange,
    required this.ondeleitem,
    required this.onEditItem,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: ListTile(
        onTap: () {
          print("click on tab items ${todo.id}");
          onToDoChange(todo);
        },
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        tileColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        title: Text(
          todo.text,
          style: TextStyle(
            fontSize: 16,
            decoration: !todo.isDone
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
        ),
        leading: Icon(
          todo.isDone ? Icons.check_box : Icons.check_box_outline_blank ,
          color: Colors.blue,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize
              .min, // สำคัญมาก: เพื่อให้ Row ใช้พื้นที่เท่าที่จำเป็น
          children: [
            IconButton(
              icon: Icon(Icons.edit, color: Colors.blue),
              onPressed: () => onEditItem(todo),
            ),
            IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () => ondeleitem(todo.id),
            ),
          ],
        ),
      ),
    );
  }
}
