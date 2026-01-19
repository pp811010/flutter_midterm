import 'package:api/pages/post_list_page.dart';
import 'package:api/pages/profile_page.dart';
import 'package:api/pages/to_do_page.dart';
import 'package:api/pages/to_do_sqlite_page.dart';
import 'package:flutter/material.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _PostListPageState();
}

class _PostListPageState extends State<App> {
  int myindex = 0;

  List<Widget> widgetList = [ListPage(), ToDoPageSql(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: IndexedStack(index: myindex, children: widgetList),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.yellow,
        onTap: (index) {
          setState(() {
            myindex = index;
          });
        },
        currentIndex: myindex,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.museum), label: "Music"),
          BottomNavigationBarItem(icon: Icon(Icons.new_label), label: "News"),
        ],
      ),
    );
  }
}
