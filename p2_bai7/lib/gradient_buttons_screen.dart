import 'package:flutter/material.dart';

// Màn hình chính chứa các button
class GradientButtonsScreen extends StatelessWidget {
  const GradientButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Gradient Buttons'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch, // Kéo dãn button theo chiều ngang
            children: [
              GradientButton(
                text: 'Click me 1',
                onPressed: () => print('Button 1 tapped'),
                gradient: LinearGradient(
                  colors: [Colors.teal.shade300, Colors.green.shade600],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              const SizedBox(height: 20),
              GradientButton(
                text: 'Click me 2',
                onPressed: () => print('Button 2 tapped'),
                gradient: const LinearGradient(
                  colors: [Color(0xFFF47C5A), Color(0xFFFDAD67)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              const SizedBox(height: 20),
              GradientButton(
                text: 'Click me 3',
                onPressed: () => print('Button 3 tapped'),
                gradient: LinearGradient(
                  colors: [Colors.blue.shade400, Colors.lightBlueAccent.shade200],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              const SizedBox(height: 20),
              GradientButton(
                text: 'Click me 4',
                onPressed: () => print('Button 4 tapped'),
                gradient: const LinearGradient(
                  colors: [Colors.black54, Colors.grey],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget tùy chỉnh cho Gradient Button
class GradientButton extends StatelessWidget {
  final String text;
  final Gradient gradient;
  final VoidCallback onPressed;

  const GradientButton({
    super.key,
    required this.text,
    required this.gradient,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(30.0), // Bo tròn các góc
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3), // Vị trí của bóng
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(30.0), // Đảm bảo hiệu ứng ripple cũng được bo tròn
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}