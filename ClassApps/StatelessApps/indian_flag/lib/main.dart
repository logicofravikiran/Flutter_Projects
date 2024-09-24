import "package:flutter/material.dart";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Indian Flag"),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 300,
                height: 70,
                color: Colors.orange,
              ),
              Container(
                width: 300,
                height: 70,
                color: Colors.white,
                child: Center(
                  child: Image.network(
                      "https://upload.wikimedia.org/wikipedia/commons/thumb/1/17/Ashoka_Chakra.svg/1024px-Ashoka_Chakra.svg.png"),
                ),
              ),
              Container(
                width: 300,
                height: 70,
                color: Colors.green,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
