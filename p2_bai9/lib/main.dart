import 'package:flutter/material.dart';

// 1. Hàm main - Điểm khởi đầu của ứng dụng
void main() {
  runApp(const MyApp());
}

// 2. Widget gốc của ứng dụng (Root Widget)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Profile Card Demo',
      home: ProfileCardScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// 3. Widget xây dựng giao diện màn hình Profile Card
class ProfileCardScreen extends StatelessWidget {
  const ProfileCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Màu nền chính của màn hình, làm nổi bật hiệu ứng
    const Color backgroundColor = Color(0xFFF0F0F0);
    const Color pinkColor = Color(0xFFF54B64);

    // Màu sắc cho hiệu ứng 3D
    final Color darkShadowColor = Colors.pink.shade700.withOpacity(0.8);
    final Color lightShadowColor = Colors.white.withOpacity(0.9);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          // Dùng Container để tạo ra hiệu ứng 3D cho viền
          child: Container(
            padding: const EdgeInsets.all(8.0), // Padding này tạo độ dày cho viền
            decoration: BoxDecoration(
              color: pinkColor, // Màu của viền
              borderRadius: BorderRadius.circular(24.0),
              boxShadow: [
                // Bóng đổ màu tối ở dưới/phải
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  offset: const Offset(5, 5),
                  blurRadius: 15,
                  spreadRadius: 1,
                ),
                // Vùng sáng màu trắng ở trên/trái
                BoxShadow(
                  color: Colors.white.withOpacity(0.7),
                  offset: const Offset(-5, -5),
                  blurRadius: 15,
                  spreadRadius: 1,
                )
              ],
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18.0),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 40.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildAvatar(),
                    const SizedBox(height: 20),
                    const Text(
                      'Hi Sir David',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Wildlife Advocate',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: pinkColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      ),
                      child: const Text(
                        'Edit Profile',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    return Container(
      width: 90,
      height: 90,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFFE0E0E0), // Màu nền của avatar
        // Avatar cũng có hiệu ứng 3D tương tự
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            offset: const Offset(4, 4),
            blurRadius: 10,
          ),
          const BoxShadow(
            color: Colors.white,
            offset: Offset(-4, -4),
            blurRadius: 10,
          )
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          const Icon(
            Icons.person,
            size: 50,
            color: Color(0xFF9E9E9E),
          ),
          Positioned(
            bottom: 5,
            right: 5,
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(color: Colors.grey.shade300, width: 2),
              ),
              child: const Icon(
                Icons.photo_camera,
                color: Color(0xFF616161),
                size: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}