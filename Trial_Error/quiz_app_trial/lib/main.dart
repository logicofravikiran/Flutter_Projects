import "package:flutter/material.dart";

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  int qNum = 0;
  List<String> questions = [
    "Q. What is Flutter?",
    "Q. What is a widget in Flutter?",
    "Q. What is the main difference between StatelessWidget and StatefulWidget?",
    "Q. How does Flutter render UI components?",
    "Q. What is the purpose of the pubspec.yaml file in a Flutter project?",
    "Q. What is hot reload in Flutter?",
    "Q. How is navigation handled between screens in Flutter?",
    "Q. What is a Future in Flutter?",
    "Q. What is BuildContext used for in Flutter?",
    "Q. What is Dart's async and await used for?"
  ];

  List<List<String>> options = [
    [
      " A. A backend framework",
      " B. A programming language",
      " C. A UI toolkit",
      " D. A web development framework"
    ],
    [
      " A. A class to define UI elements",
      " B. A backend controller",
      " C. A layout manager",
      " D. A plugin in Flutter"
    ],
    [
      " A. StatefulWidget holds state, StatelessWidget does not",
      " B. StatefulWidget has no build method, StatelessWidget has",
      " C. StatefulWidget is faster than StatelessWidget",
      " D. StatefulWidget is immutable, StatelessWidget is mutable"
    ],
    [
      " A. Using a web browser engine",
      " B. By converting to platform-specific components",
      " C. Directly rendering to a canvas",
      " D. By using a server-side rendering engine"
    ],
    [
      " A. Managing application dependencies",
      " B. Defining database models",
      " C. Configuring server settings",
      " D. Storing user session data"
    ],
    [
      " A. A feature to quickly stop and start the app",
      " B. A feature to change code and see updates without restarting the app",
      " C. A function to optimize app performance",
      " D. A tool for logging errors in real time"
    ],
    [
      " A. Using an API",
      " B. Using URL routing",
      " C. Using the Navigator class",
      " D. Using an intent system like Android"
    ],
    [
      " A. A widget to handle animations",
      " B. A class to handle asynchronous operations",
      " C. A database interface",
      " D. A layout widget for delayed rendering"
    ],
    [
      " A. To manage user sessions",
      " B. To access the location in the widget tree",
      " C. To store global app state",
      " D. To monitor network connections"
    ],
    [
      " A. To run tasks in the background",
      " B. To handle exceptions",
      " C. To perform asynchronous operations",
      " D. To manage network requests"
    ]
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Quiz App"),
          centerTitle: true,
          backgroundColor: Colors.blueAccent,
        ),
        body: Center(
          child: Column(
            children: [
              Container(
                width: 350,
                height: 100,
                color: Colors.transparent,
              ),
              Container(
                alignment: Alignment.centerLeft,
                width: 350,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: const Color.fromARGB(179, 136, 124, 124),
                ),
                child: Text(
                  questions[qNum],
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),
              ),
              Container(
                width: 350,
                height: 10,
                color: Colors.transparent,
              ),
              Column(
                children: [
                  Container(
                    alignment: Alignment.centerLeft,
                    height: 40,
                    width: 350,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(13),
                      color: const Color.fromARGB(179, 136, 124, 124),
                    ),
                    child: Text(
                      options[qNum][0],
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Container(
                    alignment: Alignment.centerLeft,
                    height: 40,
                    width: 350,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(13),
                      color: const Color.fromARGB(179, 136, 124, 124),
                    ),
                    child: Text(
                      options[qNum][1],
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Container(
                    alignment: Alignment.centerLeft,
                    height: 40,
                    width: 350,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(13),
                      color: const Color.fromARGB(179, 136, 124, 124),
                    ),
                    child: Text(
                      options[qNum][2],
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Container(
                    alignment: Alignment.centerLeft,
                    height: 40,
                    width: 350,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(13),
                      color: const Color.fromARGB(179, 136, 124, 124),
                    ),
                    child: Text(
                      options[qNum][3],
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            if (qNum < questions.length - 1) {
              qNum++;
            } else {
              qNum = 0;
            }
            setState(() {});
          },
          backgroundColor: Colors.blue,
          child: const Text("next"),
        ),
      ),
    );
  }
}
