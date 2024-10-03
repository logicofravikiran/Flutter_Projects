import 'package:flutter/material.dart';

class Instastories extends StatelessWidget {
  const Instastories({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Core2web",
      home: InstaApp(),
    );
  }
}

class InstaApp extends StatelessWidget {
  const InstaApp({super.key});
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Insta Stories"),
          backgroundColor: Colors.blue,
        ),
        body: SingleChildScrollView(
          //scrollDirection: Axis.horizontal,
          child: Column(
            children: [
              SingleChildScrollView(
                child: Row(
                  children: [
                    Container(
                      height: 200,
                      width: 200,
                      decoration: const BoxDecoration(
                          color: Colors.amber, shape: BoxShape.circle),
                    ),
                    Container(
                      height: 200,
                      width: 200,
                      decoration: const BoxDecoration(
                          color: Colors.green, shape: BoxShape.circle),
                    ),
                    Container(
                      height: 200,
                      width: 200,
                      decoration: const BoxDecoration(
                          color: Colors.pink, shape: BoxShape.circle),
                    ),
                  ],
                ),
              ),
              Container(
                height: 200,
                width: 200,
                decoration: const BoxDecoration(
                    color: Colors.amber, shape: BoxShape.circle),
              ),
              Container(
                height: 200,
                width: 200,
                decoration: const BoxDecoration(
                    color: Colors.green, shape: BoxShape.circle),
              ),
              Container(
                height: 200,
                width: 200,
                decoration: const BoxDecoration(
                    color: Colors.pink, shape: BoxShape.circle),
              ),
              Container(
                height: 200,
                width: 200,
                decoration: const BoxDecoration(
                    color: Colors.yellow, shape: BoxShape.circle),
              ),
              Container(
                height: 200,
                width: 200,
                decoration: const BoxDecoration(
                    color: Colors.blueGrey, shape: BoxShape.circle),
              ),
            ],
          ),
        ));
  }
}
