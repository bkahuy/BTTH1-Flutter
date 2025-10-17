import 'package:flutter/material.dart';

// Bước 1: Tạo một class để định nghĩa cấu trúc dữ liệu cho mỗi Workout
class Workout {
  final String title;
  final int exerciseCount;
  final int minutes;
  final int currentProgress;
  final String imageUrl;

  const Workout({
    required this.title,
    required this.exerciseCount,
    required this.minutes,
    required this.currentProgress,
    required this.imageUrl,
  });
}

// Màn hình chính
class WorkoutsScreen extends StatefulWidget {
  const WorkoutsScreen({super.key});

  @override
  State<WorkoutsScreen> createState() => _WorkoutsScreenState();
}

class _WorkoutsScreenState extends State<WorkoutsScreen> {
  // Bước 2: Tạo danh sách dữ liệu mẫu
  final List<Workout> _workouts = const [
    Workout(
      title: 'Yoga',
      exerciseCount: 3,
      minutes: 12,
      currentProgress: 0,
      imageUrl: 'assets/images/yoga.png',
    ),
    Workout(
      title: 'Pilates',
      exerciseCount: 4,
      minutes: 14,
      currentProgress: 0,
      imageUrl: 'assets/images/pilates.png',
    ),
    Workout(
      title: 'Full body',
      exerciseCount: 3,
      minutes: 12,
      currentProgress: 0,
      imageUrl: 'assets/images/full_body.png',
    ),
    Workout(
      title: 'Stretching',
      exerciseCount: 5,
      minutes: 16,
      currentProgress: 0,
      imageUrl: 'assets/images/stretching.png',
    ),
  ];

  int _selectedIndex = 1; // 0: Home, 1: Workouts, 2: Settings

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      // Sử dụng SafeArea để nội dung không bị che bởi tai thỏ hoặc thanh trạng thái
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tiêu đề "Workouts"
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: Text(
                'Workouts',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
            // Danh sách các thẻ Workout
            Expanded(
              child: ListView.builder(
                itemCount: _workouts.length,
                itemBuilder: (context, index) {
                  return WorkoutCard(workout: _workouts[index]);
                },
              ),
            ),
          ],
        ),
      ),
      // Thanh điều hướng dưới cùng
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.fitness_center), label: 'Workouts'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}

// Bước 3: Tạo một Widget riêng cho mỗi thẻ Workout để code sạch sẽ
class WorkoutCard extends StatelessWidget {
  final Workout workout;

  const WorkoutCard({super.key, required this.workout});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          // Phần thông tin bên trái
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  workout.title,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  '${workout.exerciseCount} Exercises',
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 4),
                Text(
                  '${workout.minutes} Minutes',
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 16),
                // Thanh tiến trình
                Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        value: workout.currentProgress / workout.exerciseCount,
                        backgroundColor: Colors.grey[200],
                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.purple),
                        minHeight: 6,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${workout.currentProgress}/${workout.exerciseCount}',
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Phần hình ảnh bên phải
          ClipRRect(
            borderRadius: BorderRadius.circular(12.0),
            child: Image.asset(
              workout.imageUrl,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}