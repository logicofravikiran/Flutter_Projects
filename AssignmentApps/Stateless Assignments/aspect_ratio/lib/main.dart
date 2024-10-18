import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Aspect Ratio",
          ),
          backgroundColor: Colors.pink,
          centerTitle: true,
        ),
        body: Center(
            child: Container(
          width: 300,
          height: 300,
          child: Image.network(
            "https://tse4.mm.bing.net/th?id=OIF.KAFaKJEN7BY16HGyXdjqgA&pid=Api&P=0&h=180/",
            // fit: BoxFit.cover,
          ),
        )),
      ),
    );
  }
}
