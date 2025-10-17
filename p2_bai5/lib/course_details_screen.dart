import 'package:flutter/material.dart';

class CourseDetailsScreen extends StatefulWidget {
  const CourseDetailsScreen({super.key});

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> {
  // Biến state để quản lý tab nào đang được chọn
  bool _isVideosTabSelected = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: EdgeInsets.zero, // Bỏ padding mặc định của ListView
        children: [
          _buildBanner(),
          _buildCourseInfo(),
          _buildTabButtons(),
          _buildContentSection(),
        ],
      ),
    );
  }

  // Widget cho banner đầu trang
  Widget _buildBanner() {
    return Container(
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Banner Image
          Image.asset(
            'assets/flutter_banner.png', // <-- THAY TÊN FILE ẢNH CỦA BẠN VÀO ĐÂY
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          // Play Button
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white70,
            ),
            child: const Icon(
              Icons.play_arrow,
              color: Color(0xFF6E56D4),
              size: 40,
            ),
          ),
        ],
      ),
    );
  }

  // Widget cho thông tin khóa học
  Widget _buildCourseInfo() {
    return const Padding(
      padding: EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Flutter Complete Course',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Created by Dear Programmer',
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
          SizedBox(height: 4),
          Text(
            '55 Videos',
            style: TextStyle(fontSize: 14, color: Colors.black45),
          ),
        ],
      ),
    );
  }

  // Widget cho 2 button tab
  Widget _buildTabButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        children: [
          // Videos Button
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _isVideosTabSelected = true;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _isVideosTabSelected
                    ? const Color(0xFF6E56D4) // Màu khi được chọn
                    : const Color(0xFFB3A6E9), // Màu khi không được chọn
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Videos', style: TextStyle(fontSize: 16)),
            ),
          ),
          const SizedBox(width: 16),
          // Description Button
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _isVideosTabSelected = false;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: !_isVideosTabSelected
                    ? const Color(0xFF6E56D4)
                    : const Color(0xFFB3A6E9),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Description', style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }

  // Widget cho nội dung (danh sách video hoặc mô tả)
  Widget _buildContentSection() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      // Hiển thị nội dung dựa vào tab đang được chọn
      child: _isVideosTabSelected
          ? _buildVideoList()
          : const Center(
        child: Text(
          'Course Description would be shown here.',
          style: TextStyle(fontSize: 16, color: Colors.black54),
        ),
      ),
    );
  }

  // Widget cho danh sách video
  Widget _buildVideoList() {
    return Column(
      children: [
        _VideoListItem(
          title: 'Introduction to Flutter',
          duration: '20 min 50 sec',
        ),
        _VideoListItem(
          title: 'Installing Flutter on Windows',
          duration: '20 min 50 sec',
        ),
        _VideoListItem(
          title: 'Setup Emulator on Windows',
          duration: '20 min 50 sec',
        ),
        _VideoListItem(
          title: 'Creating Our First App',
          duration: '20 min 50 sec',
        ),
      ],
    );
  }
}

// Widget tùy chỉnh cho một item trong danh sách video
class _VideoListItem extends StatelessWidget {
  final String title;
  final String duration;

  const _VideoListItem({required this.title, required this.duration});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFB3A6E9),
            ),
            child: const Icon(Icons.play_arrow, color: Color(0xFF6E56D4), size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  duration,
                  style: const TextStyle(fontSize: 14, color: Colors.black45),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}