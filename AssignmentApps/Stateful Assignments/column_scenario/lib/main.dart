import 'package:flutter/material.dart';

void main() {
  runApp(const ColumnScenario());
}

class ColumnScenario extends StatelessWidget {
  const ColumnScenario({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int counter = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Column Widgets"),
        backgroundColor: Colors.purple,
      ),
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Column(
          mainAxisAlignment: verticalPosition(),
          crossAxisAlignment: horizontalPosition(),
          children: [
            Container(
              height: 200,
              width: 200,
              color: Colors.amber,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  verticalPostionText(),
                  horizontalPostionText(),
                ],
              ),
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purple,
        onPressed: () {
          if (counter < 9) {
            counter++;
          } else {
            counter = 1;
          }
          setState(() {});
        },
        child: const Icon(Icons.arrow_forward),
      ),
    );
  }

  Text verticalPostionText() {
    if (counter < 4) {
      return const Text(
        "MainAxisAlignment.start",
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w500,
          fontSize: 15,
        ),
      );
    } else if (counter < 7 && counter >= 4) {
      return const Text(
        "MainAxisAlignment.center",
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w500,
          fontSize: 15,
        ),
      );
    } else {
      return const Text(
        "MainAxisAlignment.end",
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w500,
          fontSize: 15,
        ),
      );
    }
  }

  Text horizontalPostionText() {
    if (counter % 3 == 1) {
      return const Text(
        "CrossAxiAlignment.start",
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w500,
          fontSize: 15,
        ),
      );
    } else if (counter % 3 == 2) {
      return const Text(
        "CrossAxiAlignment.center",
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w500,
          fontSize: 15,
        ),
      );
    } else {
      return const Text(
        "CrossAxiAlignment.end",
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w500,
          fontSize: 15,
        ),
      );
    }
  }

  MainAxisAlignment verticalPosition() {
    if (counter < 4) {
      return MainAxisAlignment.start;
    } else if (counter < 7 && counter >= 4) {
      return MainAxisAlignment.center;
    } else {
      return MainAxisAlignment.end;
    }
  }

  CrossAxisAlignment horizontalPosition() {
    if (counter % 3 == 1) {
      return CrossAxisAlignment.start;
    } else if (counter % 3 == 2) {
      return CrossAxisAlignment.center;
    } else {
      return CrossAxisAlignment.end;
    }
  }
}
