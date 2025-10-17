import 'package:flutter/material.dart';
import 'workouts_screen.dart'; // Import file bạn vừa tạo

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fitness App',
      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),
      home: const WorkoutsScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}