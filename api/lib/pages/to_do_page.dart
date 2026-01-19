import 'package:api/models/todo.dart';
import 'package:api/widget/to_do_card.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../database/todo_storage.dart';

class ToDoPage extends StatefulWidget {
  const ToDoPage({super.key});

  @override
  State<ToDoPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<ToDoPage> {
  final _addInput = TextEditingController();
  DateTime? _selectedDate;
  List<Todo> allToDo = [];

  @override
  void initState() {
    super.initState();
    _loadTodos(); // 👈 โหลดข้อมูลจาก SharedPreferences
  }

  Future<void> _loadTodos() async {

    final todos = await TodoStorage.loadTodos();

    setState(() {
      allToDo = todos;
    });
  }

  // 👇 บันทึกข้อมูลลง SharedPreferences
  Future<void> _saveTodos() async {
    await TodoStorage.saveTodos(allToDo);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            _buildHeader(),
            SizedBox(height: 10),
            _buildInputAddtodo(),
            SizedBox(height: 20),
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'TO DO',
                      style: TextStyle(
                        color: const Color.fromARGB(255, 1, 1, 1),
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.start,
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: allToDo.length,

                        itemBuilder: (BuildContext context, int index) {
                          var newallToDo = allToDo.reversed.toList();
                          return ToDoCard(
                            todo: newallToDo[index],
                            changeIsDone: _handleIsDone,
                            deleteToDo: _handleDelete,
                            editToDo: _handleEdit
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputAddtodo() {
    return Column(
      children: [
        TextField(
          controller: _addInput,
          style: TextStyle(color: Colors.white),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.lightBlue[900],
            hintText: "Add Item",
            hintStyle: TextStyle(color: Colors.white),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: Colors.blue, width: 2.0),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: Colors.blue.shade700),
            ),
            suffixIcon: IconButton(
              onPressed: () {
                if (_addInput.text.isNotEmpty) {
                  _handleAddNew(_addInput.text);
                }
              },
              icon: Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.add, color: Colors.white),
              ),
            ),
          ),
        ),
        SizedBox(height: 8),
        // 👇 ปุ่มเลือกวันที่
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _pickDate,
                icon: Icon(Icons.calendar_today, size: 18),
                label: Text(
                  _selectedDate == null
                      ? 'เลือกวันที่ (ถ้ามี)'
                      : DateFormat('dd/MM/yyyy').format(_selectedDate!),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.blue[900],
                  side: BorderSide(color: Colors.blue.shade700),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
            if (_selectedDate != null) ...[
              SizedBox(width: 8),
              IconButton(
                onPressed: () {
                  setState(() {
                    _selectedDate = null;
                  });
                },
                icon: Icon(Icons.clear, color: Colors.red),
                tooltip: 'ลบวันที่',
              ),
            ],
          ],
        ),
      ],
    );
  }

  // 👇 ฟังก์ชันเลือกวันที่
  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.blue[900]!,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _handleEdit(Todo updatedTodo) {
    setState(() {
      int index = allToDo.indexWhere((item) => item.id == updatedTodo.id);
      if (index != -1) {
        allToDo[index] = updatedTodo;
      }
    });
    _saveTodos();
  }

  void _handleDelete(int id) {
    setState(() {
      allToDo.removeWhere((item) => item.id == id);
    });
    _saveTodos();
  }

  void _handleIsDone(Todo todo) {
    setState(() {
      todo.isDone = !todo.isDone;
    });
    _saveTodos();
  }

  void _handleAddNew(String task) {
    setState(() {
      allToDo.add(
        Todo(
          id: allToDo.length + 1,
          name: task,
          isDone: false,
          dueDate: _selectedDate,
        ),
      );
    });
    _addInput.clear();
    _selectedDate = null;
    _saveTodos();
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(Icons.menu),
        CircleAvatar(
          radius: 15,
          backgroundImage: NetworkImage(
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSffYuLFuS95xHTgmLdZzGO46H3iAQvJUzJ1g&s',
          ),
        ),
      ],
    );
  }
}
