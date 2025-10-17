import 'package:flutter/material.dart';
import 'button_styles_screen.dart'; // Import file bạn vừa tạo

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Button Styles Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ButtonStylesScreen(), // Đặt màn hình này làm màn hình chính
      debugShowCheckedModeBanner: false,
    );
  }
}