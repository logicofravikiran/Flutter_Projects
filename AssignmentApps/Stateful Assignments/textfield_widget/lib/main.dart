import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: TextFieldWidget(),
    );
  }
}

class TextFieldWidget extends StatefulWidget {
  const TextFieldWidget({super.key});

  @override
  State<TextFieldWidget> createState() => _TextfieldWidget();
}

class _TextfieldWidget extends State<TextFieldWidget> {
  TextEditingController nameController = TextEditingController();

  List myName = ["ravikiran"];
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Textfield Widget",
          style: TextStyle(fontWeight: FontWeight.w500, fontFamily: "georgia"),
        ),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),
      body: Column(
        children: [
          const SizedBox(
            height: 20,
          ),
          Container(
            height: 70,
            padding: const EdgeInsets.all(5),
            child: TextField(
              controller: nameController,
              decoration: const InputDecoration(
                prefixIcon: Icon(
                  Icons.person,
                  weight: 10,
                  size: 20,
                  color: Colors.black,
                ),
                hintText: "Enter Name",
                hintStyle: TextStyle(
                  color: Colors.grey,
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
                suffix: Icon(
                  Icons.visibility,
                  weight: 10,
                  size: 20,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(15),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          GestureDetector(
            child: Container(
              alignment: Alignment.center,
              height: 40,
              width: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.blue,
              ),
              child: const Text(
                "Add Data",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.w200,
                ),
              ),
            ),
            onTap: () {
              myName.add(nameController.text);
              print("Name: ${myName[index]}");
              nameController.clear;
              setState(() {});
            },
          ),
          const SizedBox(
            height: 20,
          ),
          Container(
            alignment: Alignment.center,
            width: MediaQuery.of(context).size.width,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: myName.length,
              itemBuilder: (context, index) {
                return Text(
                  "Name: ${myName[index]}",
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
