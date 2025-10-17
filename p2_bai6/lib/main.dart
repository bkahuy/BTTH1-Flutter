import 'package:flutter/material.dart';
import 'product_details_screen.dart'; // Import file bạn vừa tạo

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'E-commerce App',
      home: ProductDetailsScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}