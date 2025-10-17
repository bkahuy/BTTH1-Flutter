import 'package:flutter/material.dart';
import 'user_list_screen.dart'; // Import file bạn vừa tạo

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'User List Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue, // Đặt màu chủ đạo là xanh
        appBarTheme: const AppBarTheme(
          // Để đảm bảo màu chữ trên AppBar là trắng
          foregroundColor: Colors.white,
        ),
      ),
      home: const UserListScreen(), // Đặt màn hình này làm màn hình chính
      debugShowCheckedModeBanner: false,
    );
  }
}