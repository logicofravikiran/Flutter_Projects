import 'package:flutter/material.dart';

void main() {
  runApp(const CrickPlayer());
}

class CrickPlayer extends StatefulWidget {
  const CrickPlayer({super.key});

  @override
  State createState() => _CrickPlayerState();
}

class _CrickPlayerState extends State<CrickPlayer> {
  List<String> imageList = [
    // Testable URLs
    "https://tse4.mm.bing.net/th?id=OIP.h_SWAoj5tw44YwJnJ2XN3QHaEz&pid=Api&P=0&h=180",
    "https://tse4.mm.bing.net/th?id=OIP.hm5NUHlIOOjRr7BRNFLZCQHaHe&pid=Api&P=0&h=180",
    "https://tse2.mm.bing.net/th?id=OIP.4z2feTp_Mw25d-lmn1wMdQAAAA&pid=Api&P=0&h=180",
    "https://tse3.mm.bing.net/th?id=OIP.HZ5_r60rdZ-LvCJRBfwe-gHaFY&pid=Api&P=0&h=180",
    "https://tse4.mm.bing.net/th?id=OIP.yYnI1th1gK-Rgc-izcM27AHaEK&pid=Api&P=0&h=180"
  ];

  int index = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Cricketers Image Changer",
            style: TextStyle(
              fontWeight: FontWeight.w700,
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 36, 212, 236),
        ),
        body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // const SizedBox(
              //   width: 40,
              // ),
              FloatingActionButton(
                onPressed: () {
                  if (index > 0) {
                    index--;
                  } else {
                    index = imageList.length - 1;
                  }
                  setState(() {});
                },
                backgroundColor: const Color.fromARGB(255, 30, 66, 185),
                child: const Icon(Icons.arrow_back_ios),
              ),
              const SizedBox(
                width: 10,
              ),
              Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Container(
                  height: 270,
                  width: 270,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color.fromARGB(0, 170, 28, 28),
                  ),
                  child: Image.network(
                    "https://tse4.mm.bing.net/th?id=OIP.h_SWAoj5tw44YwJnJ2XN3QHaEz&pid=Api&P=0&h=180",
                    fit: BoxFit.cover,
                  ),
                ),
              ]),
              const SizedBox(
                width: 10,
              ),
              FloatingActionButton(
                onPressed: () {
                  if (index < imageList.length - 1) {
                    index++;
                  } else {
                    index = 0;
                  }
                  setState(() {});
                },
                backgroundColor: const Color.fromARGB(255, 124, 189, 243),
                child: const Icon(Icons.arrow_forward_ios),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
