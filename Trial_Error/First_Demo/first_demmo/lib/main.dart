import 'package:first_demmo/InstaStories.dart';
import 'package:first_demmo/MultipleRows.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MultiRows());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Core2web",
      home: TestApp(),
    );
  }
}

class TestApp extends StatelessWidget {
  const TestApp({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FirstApp"),
        backgroundColor: Colors.blue,
      ),
      body: Container(
        height: 200,
        width: 200,
        decoration:
            const BoxDecoration(color: Colors.amber, shape: BoxShape.circle),
      ),
    );
  }
}
