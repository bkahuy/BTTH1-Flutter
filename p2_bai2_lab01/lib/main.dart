import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rich Text Example',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const RichTextPage(),
    );
  }
}

class RichTextPage extends StatefulWidget {
  const RichTextPage({super.key});

  @override
  State<RichTextPage> createState() => _RichTextPageState();
}

class _RichTextPageState extends State<RichTextPage> {
  bool isExpanded = false;

  // hàm mở link/sdt/email
  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Không mở được: $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Custom Rich Text Example"),
          backgroundColor: Colors.blue,
        ),
        body: Padding(
            padding: const EdgeInsets.all(12),
            child: SingleChildScrollView(
              child: RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 15,
                      height: 1.4,
                    ),
                    children: [
                    const TextSpan(
                    text: "Flutter ",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                  TextSpan(
                    text: isExpanded
                        ? "is an open-source UI software development kit created by Google. It is used to develop cross platform applications for Android, iOS, Linux, macOS, Windows, Google Fuchsia, and the web from a single codebase. First described in 2015, Flutter was released in May 2017.\n\n"
                        : "is an open-source UI software development kit created by Google... ",
                  ),
                  if (isExpanded) ...[
              TextSpan(
              text: "Contact on ",
            ),
            TextSpan(
              text: "+910000210056",
              style: const TextStyle(
                  color: Colors.blue,
                  decoration: TextDecoration.underline),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  _launchUrl("tel:+910000210056");
                },
            ),
            const TextSpan(text: ". Our email address is "),
            TextSpan(
                text: "test@examplemail.org",
                style: const TextStyle(
                  color: Colors.blue,
                    decoration: TextDecoration.underline),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  _launchUrl("mailto:test@examplemail.org");
                },
            ),
                    const TextSpan(text: ".\nFor more details check "),
                    TextSpan(
                      text: "https://www.google.com",
                      style: const TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          _launchUrl("https://www.google.com");
                        },
                    ),
                    const TextSpan(text: "\n"),
                  ],
                      TextSpan(
                        text: isExpanded ? "Read less" : "Read more",
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.w600,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            setState(() {
                              isExpanded = !isExpanded;
                            });
                          },
                      ),
                    ],
                  ),
              ),
            ),
        ),
    );
  }
}