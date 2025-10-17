import 'package:flutter/material.dart';
import 'gradient_buttons_screen.dart'; // Import file bạn vừa tạo

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Gradient Buttons Demo',
      home: GradientButtonsScreen(), // Đặt màn hình này làm màn hình chính
      debugShowCheckedModeBanner: false,
    );
  }
}