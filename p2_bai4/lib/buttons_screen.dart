import 'package:flutter/material.dart';

// Màn hình chính chứa danh sách các button
class ButtonsScreen extends StatelessWidget {
  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        // Giả lập icon back và title như trong ảnh
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black54),
          onPressed: () {
            // Thêm hành động quay lại nếu cần
          },
        ),
        title: const Text(
          'App Buttons',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0, // Bỏ bóng của AppBar
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: ListView( // Sử dụng ListView để tránh tràn màn hình
          children: [
            // --- Primary Button ---
            AppButton.primary(
              text: 'AppButton.primary()',
              onPressed: () => print('Primary Button Tapped'),
            ),
            const SizedBox(height: 16),

            // --- Primary Button Disabled ---
            AppButton.primary(
              text: 'AppButton.primary() - disabled',
              onPressed: null, // Truyền null để vô hiệu hóa button
            ),
            const SizedBox(height: 16),

            // --- Outlined Button ---
            AppButton.outlined(
              text: 'AppButton.outlined()',
              onPressed: () => print('Outlined Button Tapped'),
            ),
            const SizedBox(height: 16),

            // --- Gradient Button ---
            AppButton.gradient(
              text: 'AppButton.gradient()',
              onPressed: () => print('Gradient Button Tapped'),
              gradient: const LinearGradient(
                colors: [Color(0xFF3A4EAF), Color(0xFF5669C2)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
            const SizedBox(height: 16),

            // --- Accent Gradient Button ---
            AppButton.gradient(
              text: 'AppButton.accentGradient()',
              onPressed: () => print('Accent Gradient Tapped'),
              gradient: const LinearGradient(
                colors: [Color(0xFF4CAF50), Color(0xFF81C784)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
            const SizedBox(height: 32),

            // --- Text Button ---
            TextButton(
              onPressed: () => print('Text Button Tapped'),
              child: const Text(
                'AppTextButton()',
                style: TextStyle(color: Color(0xFF5669C2), fontSize: 16),
              ),
            ),
            const SizedBox(height: 8),

            // --- Disabled Text Button ---
            TextButton(
              onPressed: null, // Truyền null để vô hiệu hóa
              child: const Text(
                'disabled AppTextButton()',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget AppButton tùy chỉnh
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;
  final Gradient? gradient;

  // Constructor chính (private)
  const AppButton._({
    super.key,
    required this.text,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
    this.gradient,
  });

  // Constructor cho Primary Button
  factory AppButton.primary({
    required String text,
    required VoidCallback? onPressed,
  }) {
    return AppButton._(
      text: text,
      onPressed: onPressed,
      backgroundColor: const Color(0xFF5669C2),
      textColor: Colors.white,
    );
  }

  // Constructor cho Outlined Button
  factory AppButton.outlined({
    required String text,
    required VoidCallback? onPressed,
  }) {
    return AppButton._(
      text: text,
      onPressed: onPressed,
      backgroundColor: Colors.white,
      textColor: const Color(0xFF5669C2),
      borderColor: const Color(0xFF5669C2),
    );
  }

  // Constructor cho Gradient Button
  factory AppButton.gradient({
    required String text,
    required VoidCallback? onPressed,
    required Gradient gradient,
  }) {
    return AppButton._(
      text: text,
      onPressed: onPressed,
      gradient: gradient,
      textColor: Colors.white,
    );
  }


  @override
  Widget build(BuildContext context) {
    final bool isDisabled = onPressed == null;

    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: isDisabled ? Colors.grey.shade300 : backgroundColor,
        gradient: isDisabled ? null : gradient,
        borderRadius: BorderRadius.circular(8.0),
        border: borderColor != null
            ? Border.all(color: borderColor!, width: 1.5)
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(8.0),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: isDisabled
                    ? Colors.grey.shade600
                    : textColor,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}