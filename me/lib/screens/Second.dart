import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:me/data/database.dart';
import 'package:me/models/todo.dart';
import 'package:me/widgets/todoCard.dart';

class SecondPage extends StatefulWidget {
  final String name;
  const SecondPage({super.key, required this.name});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  final _formKey = GlobalKey<FormState>();
  final taskController = TextEditingController();
  final taskNameController = TextEditingController();
  final loacationController = TextEditingController();

  todoDatabase db = todoDatabase();
  final _myBox = Hive.box("myBox");

  @override
  void initState() {
    if (_myBox.get("ALLTODOLISTS") == null) {
      db.createInittalData();
    } else {
      db.loadData();
      print(db.alltodos.toList());
    }
    super.initState();
  }

  @override
  void dispose() {
    // ← เพิ่มตรงนี้
    taskController.dispose();
    loacationController.dispose();
    taskNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("To do list"),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 10),
            Text(
              "Search",
              textAlign: TextAlign.left,
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            _buildSearchBar(),
            SizedBox(height: 20),
            Form(
              key: _formKey,
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(
                        hintText: "Name task",
                        labelText: "Name task",
                      ),
                      controller: taskController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter name of task';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(width: 2),
                  ElevatedButton(
                    onPressed: () {
                      // Validate returns true if the form is valid, or false otherwise.
                      if (_formKey.currentState!.validate()) {
                        // If the form is valid, display a snackbar. In the real world,
                        // you'd often call a server or save the information in a database.
                        _handleAddNewTasks();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12), // <-- Radius
                      ),
                    ),
                    child: Text('save', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
            Text(
              "Recently Viewed",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(vertical: 10),
                itemCount: db.alltodos.length,
                itemBuilder: (BuildContext context, int index) {
                  final reversedList = db.alltodos.reversed.toList();
                  return ToDoCard(
                    todo: reversedList[index],
                    deleteitem: handleDelete,
                    checktask: handlecheckbox,
                    editTask: handleEditTask,
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showDialogAddTask(context);
        },
        label: const Text('Add'),
        icon: Icon(Icons.add),
        backgroundColor: Colors.amberAccent,
      ),
    );
  }

  void _showDialogAddTask(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Add New Tasks", style: TextStyle(fontSize: 16)),
          icon: Icon(Icons.baby_changing_station),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: taskNameController,
                decoration: InputDecoration(hintText: "add new task"),
              ),
              TextField(
                controller: loacationController,
                decoration: InputDecoration(hintText: "location"),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      _handleAddNewTasksFromShowDialog();
                    },
                    child: Text("Save"),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _handleAddNewTasksFromShowDialog() {
    final newtask = Todo(
      id: db.alltodos.length + 1,
      location: loacationController.text,
      task: taskNameController.text,
      date: DateTime.now(),
      isDone: false,
    );
    setState(() {
      db.alltodos.add(newtask);
    });
    loacationController.clear();
    taskNameController.clear();
    db.updateDataBase();
  }

  void _handleAddNewTasks() {
    final newtask = Todo(
      id: db.alltodos.length + 1,
      location: "school",
      task: taskController.text,
      date: DateTime.now(),
      isDone: false,
    );
    setState(() {
      db.alltodos.add(newtask);
    });
    taskController.clear(); //
    db.updateDataBase();
  }

  void handleDelete(int id) {
    setState(() {
      db.alltodos.removeWhere((item) => item.id == id);
    });
    db.updateDataBase();
  }

  void handlecheckbox(Todo todo) {
    setState(() {
      todo.isDone = !todo.isDone;
    });
    db.updateDataBase();
  }

  void handleEditTask(Todo todo, String newtask) {
    setState(() {
      todo.task = newtask;
    });
    db.updateDataBase();
  }

  Widget _buildSearchBar() {
    return TextField(
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color.fromARGB(78, 207, 207, 207),
        hintText: 'Enter a search term',
        prefixIcon: Icon(Icons.search),
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
