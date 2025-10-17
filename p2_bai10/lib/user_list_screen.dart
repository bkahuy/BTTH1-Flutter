import 'package:flutter/material.dart';

class UserListScreen extends StatelessWidget {
  const UserListScreen({super.key});

  // Dữ liệu mẫu cho danh sách người dùng
  final List<String> _users = const [
    'Liam',
    'Noah',
    'Oliver',
    'William',
    'Elijah',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pop Menu with List',
          style: TextStyle(color: Colors.white), // Chữ trắng trên AppBar
        ),
        backgroundColor: Colors.blue, // Màu xanh cho AppBar
        centerTitle: true, // <-- THAY ĐỔI NẰM Ở ĐÂY
      ),
      body: ListView.builder(
        itemCount: _users.length,
        itemBuilder: (context, index) {
          final String userName = _users[index];
          final String initial = userName[0]; // Lấy chữ cái đầu tiên

          return Column(
            children: [
              ListTile(
                // Avatar chữ cái đầu
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).primaryColor,
                  child: Text(
                    initial,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                // Tên người dùng
                title: Text(
                  userName,
                  style: const TextStyle(fontSize: 16),
                ),
                onTap: () {
                  // Xử lý khi người dùng nhấn vào một mục
                  print('Tapped on ${userName}');
                },
              ),
            ],
          );
        },
      ),
    );
  }
}