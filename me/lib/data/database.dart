import 'package:hive_flutter/adapters.dart';
import '../models/todo.dart';

class todoDatabase {
  List<Todo> alltodos = [];

  final _mybox = Hive.box('myBox');

  void createInittalData() {
    alltodos = [
      Todo(
        id: 1,
        location: "ห้องนั่งเล่น",
        task: "ดูดฝุ่นและถูพื้น",
        date: DateTime(2026, 1, 18, 10, 0),
        isDone: false,
      ),
      Todo(
        id: 2,
        location: "ซูเปอร์มาร์เก็ต",
        task: "ซื้อของสดและนมสด",
        date: DateTime(2026, 1, 18, 15, 30),
        isDone: true,
      ),
      Todo(
        id: 3,
        location: "ฟิตเนส",
        task: "ออกกำลังกายช่วงเย็น",
        date: DateTime(2026, 1, 19, 18, 0),
        isDone: false,
      ),
      Todo(
        id: 4,
        location: "ห้องทำงาน",
        task: "ส่งรายงานความคืบหน้าโปรเจกต์",
        date: DateTime(2026, 1, 20, 09, 0),
        isDone: false,
      ),
      Todo(
        id: 5,
        location: "โรงพยาบาลสัตว์",
        task: "พาสุนัขไปฉีดวัคซีน",
        date: DateTime(2026, 1, 21, 11, 0),
        isDone: false,
      ),
    ];
  }

  void loadData() {
    var data = _mybox.get("ALLTODOLISTS");
    if (data != null) {
    // แปลงข้อมูลจาก Hive กลับมาเป็น List<Todo>
    alltodos = List<Todo>.from(data);
  }
  }

  void updateDataBase() {
    _mybox.put("ALLTODOLISTS", alltodos);
    print("---------- รายการล่าสุด ----------");
    alltodos.forEach((item) => print(item));
  }

}
