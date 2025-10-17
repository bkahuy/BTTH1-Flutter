import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RichText Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // Đặt màu nền trắng cho Scaffold mặc định
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const RichTextScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class RichTextScreen extends StatelessWidget {
  const RichTextScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RichText'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.black,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: 'Hello ',
                      style: TextStyle(color: Color(0xFF1DE9B6)),
                    ),
                    TextSpan(
                      text: 'World',
                      style: TextStyle(color: Colors.blue),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: 'Hello ',
                      style: TextStyle(color: Color(0xFF1DE9B6),),

                    ),
                    TextSpan(
                      text: 'World ',
                      style: TextStyle(color: Colors.blue),
                    ),
                    TextSpan(
                      text: '👋',
                      style: TextStyle(fontSize: 22),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Dòng "Contact me via"
              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                  children: <InlineSpan>[
                    const TextSpan(text: 'Contact me via: '),
                    const WidgetSpan(
                      child: Icon(Icons.email, color: Colors.blue, size: 18),
                      alignment: PlaceholderAlignment.middle,
                    ),
                    TextSpan(
                      text: ' Email',
                      style: const TextStyle(
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                      // Thêm sự kiện nhấn vào
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          print('Email link tapped!');
                        },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                  children: <TextSpan>[
                    const TextSpan(text: 'Call Me: '),
                    TextSpan(
                      text: '+1234987654321',
                      style: const TextStyle(
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          print('Phone number tapped!');
                        },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                  children: <TextSpan>[
                    const TextSpan(text: 'Read My Blog '),
                    TextSpan(
                      text: 'HERE',
                      style: const TextStyle(
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          print('Blog link tapped!');
                        },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}