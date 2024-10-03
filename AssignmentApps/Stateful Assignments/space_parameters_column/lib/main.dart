import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: SpaceParameters(),
    );
  }
}

class SpaceParameters extends StatefulWidget {
  const SpaceParameters({super.key});

  @override
  State createState() => _SpaceParameters();
}

class _SpaceParameters extends State {
  int counter = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: spaceParaText(),
        centerTitle: true,
        backgroundColor: Colors.purpleAccent,
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        child: Column(
          mainAxisAlignment: spacePara(),
          children: [
            Container(
              height: 200,
              width: 200,
              color: Colors.pink,
            ),
            Container(
              height: 200,
              width: 200,
              color: Colors.pink,
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (counter < 3) {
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

  MainAxisAlignment spacePara() {
    if (counter == 1) {
      return MainAxisAlignment.spaceAround;
    } else if (counter == 2) {
      return MainAxisAlignment.spaceBetween;
    } else {
      return MainAxisAlignment.spaceEvenly;
    }
  }

  Text spaceParaText() {
    if (counter == 1) {
      return const Text(
        "SpaceAround",
        style: TextStyle(
          fontWeight: FontWeight.w900,
          fontSize: 30,
        ),
      );
    } else if (counter == 2) {
      return const Text(
        "Space Between",
        style: TextStyle(
          fontWeight: FontWeight.w900,
          fontSize: 30,
        ),
      );
    } else {
      return const Text(
        "Space Evenly",
        style: TextStyle(
          fontWeight: FontWeight.w900,
          fontSize: 30,
        ),
      );
    }
  }
}
