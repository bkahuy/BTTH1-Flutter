import 'package:flutter/material.dart';
import 'course_details_screen.dart'; // Import file bạn vừa tạo

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Flutter Course App',
      home: CourseDetailsScreen(), // Đặt màn hình chi tiết khóa học làm màn hình chính
      debugShowCheckedModeBanner: false,
    );
  }
}