import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ListviewBuilder(),
    );
  }
}

class ListviewBuilder extends StatefulWidget {
  const ListviewBuilder({super.key});

  @override
  State<ListviewBuilder> createState() => _ListviewBuilderState();
}

class _ListviewBuilderState extends State<ListviewBuilder> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ListviewBuilder"),
        centerTitle: true,
        backgroundColor: Colors.cyanAccent,
      ),
      body: ListView.builder(
        itemCount: 30,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (BuildContext context, int index) {
          return Text(
            "Index: $index",
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w300,
              fontFamily: "Georgia",
            ),
          );
        },
      ),
    );
  }
}
