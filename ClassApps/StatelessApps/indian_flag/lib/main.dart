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
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 150,
                      height: 350,
                      color: Colors.transparent,
                    ),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 10,
                      height: 8,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color: Colors.deepOrangeAccent),
                    ),
                    Container(
                      width: 5,
                      height: 350,
                      color: Colors.black,
                    ),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 150,
                      height: 33,
                      color: Colors.orange,
                    ),
                    Container(
                      width: 150,
                      height: 33,
                      color: Colors.white,
                      child: Center(
                        child: Image.network(
                            "https://upload.wikimedia.org/wikipedia/commons/thumb/1/17/Ashoka_Chakra.svg/1024px-Ashoka_Chakra.svg.png"),
                      ),
                    ),
                    Container(
                      width: 150,
                      height: 33,
                      color: Colors.green,
                    ),
                    Container(
                      width: 150,
                      height: 250,
                      color: Colors.transparent,
                    ),
                  ],
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Container(
                      width: 100,
                      height: 40,
                      color: const Color.fromARGB(255, 136, 124, 119),
                      alignment: Alignment.center,
                      child: const Text(
                        "Bharat",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    Container(
                      width: 170,
                      height: 40,
                      color: const Color.fromARGB(255, 96, 81, 76),
                      alignment: Alignment.center,
                      child: const Text(
                        "Mata",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    Container(
                      width: 240,
                      height: 40,
                      color: const Color.fromARGB(255, 63, 53, 50),
                      alignment: Alignment.center,
                      child: const Text(
                        "ki Jay",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
