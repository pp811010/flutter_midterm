import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        // ใช้ width/height แบบ infinity เพื่อให้สีขาวเต็มหน้าจอจริงๆ
        width: double.infinity,
        height: double.infinity,
        color: Colors.white,
        child: const Text("test"),
      ),
    );
  }
}
