import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:v1/models/to_do_list.dart';
import '../widgets/todo_item.dart';

class Home extends StatefulWidget {
  Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // final List<ToDoList> alltodolist = [
  //   ToDoList(
  //     id: 1,
  //     text: "เครียมสอบ flutter",
  //     icon: Icon(Icons.menu),
  //     isDone: false,
  //   ),
  //   ToDoList(id: 2, text: "ออกกำลังกาย", icon: Icon(Icons.menu), isDone: false),
  //   ToDoList(id: 3, text: "ทำ Project", icon: Icon(Icons.menu), isDone: false),
  // ];

  List<ToDoList> alltodolist = [];

  final _todoController = TextEditingController();
  List<ToDoList> foundtodo = [];

  // --- ฟังก์ชันบันทึกข้อมูล ---
  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    // แปลง List ของ Object ให้กลายเป็น JSON String
    String jsonString = jsonEncode(
      alltodolist.map((item) => item.toJson()).toList(),
    );
    await prefs.setString('todo_data', jsonString);
  }

  // --- ฟังก์ชันดึงข้อมูล (เรียกใช้ใน initState) ---
  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    String? jsonString = prefs.getString('todo_data');

    if (jsonString != null) {
      List<dynamic> jsonList = jsonDecode(jsonString);
      setState(() {
        alltodolist = jsonList.map((item) => ToDoList.fromJson(item)).toList();
        foundtodo = alltodolist; // อย่าลืมอัปเดตตัวที่ใช้โชว์ใน ListView ด้วย
      });
      print('alltodolist: ${alltodolist.map((item)=>item.toJson()).toList()}');
    } else {
      setState(() {
        alltodolist = [
          ToDoList(id: 1, text: "เครียมสอบ flutter", isDone: false),
          ToDoList(id: 2, text: "ออกกำลังกาย", isDone: false),
          ToDoList(id: 3, text: "ทำ Project", isDone: false),
        ];
        foundtodo = alltodolist;
      });
      _saveData();
    }
  }

  @override
  void initState() {
    foundtodo = alltodolist;
    _loadData();
    super.initState();
  }

  @override
  void dispose() {
    _todoController.dispose(); // เพิ่มตรงนี้ด้วยครับ
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Stack(
        // ใช้ Stack เพื่อให้ปุ่มเพิ่มรายการลอยทับอยู่ด้านบนได้
        children: [
          // 1. ส่วนเนื้อหาหลัก (Search + List)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Column(
              children: [
                searchBox(),
                Container(
                  alignment: Alignment.centerLeft, // ให้ข้อความชิดซ้าย
                  margin: const EdgeInsets.only(top: 50, bottom: 20),
                  child: const Text(
                    "All To do",
                    style: TextStyle(fontSize: 25),
                  ),
                ),
                Expanded(
                  // ลิสต์จะใช้พื้นที่ที่เหลือทั้งหมด แต่ไม่ทับส่วนล่างสุด
                  child: ListView.builder(
                    itemCount: foundtodo.length,
                    itemBuilder: (context, index) {
                      return ToDoItem(
                        todo: foundtodo[index],
                        onToDoChange: _handleToDoChange,
                        ondeleitem: _handleToDoDelete,
                        onEditItem: editTask,
                      );
                    },
                  ),
                ),
                const SizedBox(
                  height: 80,
                ), // เว้นพื้นที่ด้านล่างไว้ให้ช่องกรอกข้อมูล
              ],
            ),
          ),

          // 2. ส่วนช่องกรอกข้อมูลใหม่ (ล่างสุด)
          Align(
            alignment: Alignment.bottomCenter,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(
                      bottom: 20,
                      right: 20,
                      left: 20,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.grey,
                          offset: Offset(0.0, 0.0),
                          blurRadius: 10.0,
                          spreadRadius: 0.0,
                        ),
                      ],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextField(
                      controller: _todoController,
                      decoration: const InputDecoration(
                        hintText: 'Add a new todo item',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                // ปุ่มกดเพิ่ม (Optional: ถ้าคุณอยากได้ปุ่มเครื่องหมาย +)
                Container(
                  margin: const EdgeInsets.only(bottom: 20, right: 20),
                  child: ElevatedButton(
                    onPressed: () {
                      _addToNew(_todoController.text);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: const Size(60, 60),
                      elevation: 10,
                    ),
                    child: const Text(
                      '+',
                      style: TextStyle(fontSize: 40, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: const Color.fromARGB(195, 241, 241, 241),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.menu, color: Colors.black, size: 30),
          Container(
            height: 40,
            width: 40,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(40),
              child: Image.asset(
                'assets/images/มาลีสวยมาก2.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleToDoChange(ToDoList todo) {
    setState(() {
      todo.isDone = !todo.isDone;
    });
    _saveData();
  }

  void _handleToDoDelete(int id) {
    setState(() {
      alltodolist.removeWhere((item) => item.id == id);
    });
    _saveData();
  }

  void _addToNew(String text) {
    setState(() {
      alltodolist.add(
        ToDoList(id: alltodolist.length + 1, text: text, isDone: false),
      );
    });
    _todoController.clear();
    _saveData();
  }

  void searchtodo(String search) {
    List<ToDoList> result = [];
    if (search.isEmpty) {
      result = alltodolist;
    } else {
      result = alltodolist
          .where(
            (item) => item.text.toLowerCase().contains(search.toLowerCase()),
          )
          .toList();
    }
    setState(() {
      foundtodo = result;
    });
  }

  void editTask(ToDoList todo) {
    showDialog(
      context: context,
      builder: (context) => EditTaskDialog(
        todo: todo,
        onSave: (newText) => _handleToDoEdit(todo, newText),
      ),
    );
  }

  void _handleToDoEdit(ToDoList todo, String newText) {
    setState(() {
      todo = alltodolist.where((item) => item.id == todo.id).first;
      todo.text = newText;
    });
    _saveData();
  }

  Widget searchBox() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: TextField(
        onChanged: (value) => searchtodo(value),
        autofocus: true,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: 'Enter a search term',
          hintStyle: TextStyle(color: Colors.blue),
          prefixIcon: Icon(Icons.search, color: Colors.black, size: 20),
          prefixIconConstraints: BoxConstraints(maxHeight: 20, minWidth: 25),
          contentPadding: EdgeInsets.all(0),
        ),
      ),
    );
  }
}

class EditTaskDialog extends StatefulWidget {
  final ToDoList todo;
  final Function(String) onSave;

  const EditTaskDialog({Key? key, required this.todo, required this.onSave})
    : super(key: key);

  @override
  State<EditTaskDialog> createState() => _EditTaskDialogState();
}

class _EditTaskDialogState extends State<EditTaskDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.todo.text);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('แก้ไข task'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        decoration: const InputDecoration(hintText: "Update your task"),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_controller.text.isNotEmpty) {
              widget.onSave(_controller.text);
              Navigator.pop(context);
            }
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
