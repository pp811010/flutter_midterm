import 'package:api/models/todo.dart';
import 'package:api/widget/to_do_card.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../database/database_helper.dart'; // 👈 เปลี่ยนเป็น database_helper

class ToDoPageSql extends StatefulWidget {
  const ToDoPageSql({super.key});

  @override
  State<ToDoPageSql> createState() => _SearchPageState();
}

class _SearchPageState extends State<ToDoPageSql> {
  final _addInput = TextEditingController();
  DateTime? _selectedDate;
  final dbHelper = DatabaseHelper.instance; // 👈 สร้าง instance
  List<Todo> allToDo = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTodos();
  }

  // 👇 โหลดข้อมูลจาก SQLite
  Future<void> _loadTodos() async {
    setState(() {
      isLoading = true;
    });

    final todos = await dbHelper.readAll();

    setState(() {
      allToDo = todos;
      isLoading = false;
    });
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
                  children: [
                    Text(
                      'TO DO',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Expanded(
                      child: isLoading
                          ? Center(child: CircularProgressIndicator())
                          : allToDo.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.inbox_outlined,
                                        size: 80,
                                        color: Colors.grey[300],
                                      ),
                                      SizedBox(height: 16),
                                      Text(
                                        'ยังไม่มีรายการ',
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: allToDo.length,
                                  itemBuilder: (BuildContext context, int index) {
                                    return ToDoCard(
                                      todo: allToDo[index],
                                      changeIsDone: _handleIsDone,
                                      deleteToDo: _handleDelete,
                                      editToDo: _handleEdit,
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

  // 👇 ลบจาก SQLite
  Future<void> _handleDelete(int? id) async {
    if (id == null) return;

    await dbHelper.delete(id);
    _loadTodos(); // โหลดข้อมูลใหม่
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('ลบรายการแล้ว'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  // 👇 อัพเดทสถานะใน SQLite
  Future<void> _handleIsDone(Todo todo) async {
    todo.isDone = !todo.isDone;
    await dbHelper.update(todo);
    _loadTodos(); // โหลดข้อมูลใหม่
  }

  // 👇 แก้ไขใน SQLite
  Future<void> _handleEdit(Todo updatedTodo) async {
    await dbHelper.update(updatedTodo);
    _loadTodos(); // โหลดข้อมูลใหม่
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('แก้ไขเรียบร้อย'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  // 👇 เพิ่มลง SQLite
  Future<void> _handleAddNew(String task) async {
    final newTodo = Todo(
      name: task,
      isDone: false,
      dueDate: _selectedDate,
    );

    await dbHelper.create(newTodo);
    
    _addInput.clear();
    setState(() {
      _selectedDate = null;
    });
    
    _loadTodos(); // โหลดข้อมูลใหม่
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('เพิ่มรายการแล้ว'),
        duration: Duration(seconds: 2),
      ),
    );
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

  @override
  void dispose() {
    _addInput.dispose();
    super.dispose();
  }
}