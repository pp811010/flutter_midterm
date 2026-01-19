import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import './screens/login.dart';
import 'package:me/models/todo.dart';

void main() async {

  // init hive 
  await Hive.initFlutter();
  Hive.registerAdapter(TodoAdapter());
  // open a box
  var box = await Hive.openBox("myBox");
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Login()
    );
  }
}
