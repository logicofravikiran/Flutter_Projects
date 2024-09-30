import "package:flutter/material.dart";
import "package:flutter/widgets.dart";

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
  List<Map> questions = [
    {
      "question": "Q. What is Flutter?",
      "options": [
        "A backend framework",
        "A programming language",
        "A UI toolkit",
        "A web development framework"
      ],
      "answer": 2
    },
    {
      "question": "Q. What is a widget in Flutter?",
      "options": [
        "A class to define UI elements",
        "A backend controller",
        "A layout manager",
        "A plugin in Flutter"
      ],
      "answer": 0
    },
    {
      "question":
          "Q. What is the main difference between StatelessWidget and StatefulWidget?",
      "options": [
        "StatefulWidget holds state, StatelessWidget does not",
        "StatefulWidget has no build method, StatelessWidget has",
        "StatefulWidget is faster than StatelessWidget",
        "StatefulWidget is immutable, StatelessWidget is mutable"
      ],
      "answer": 0
    },
    {
      "question": "Q. How does Flutter render UI components?",
      "options": [
        "Using a web browser engine",
        "By converting to platform-specific components",
        "Directly rendering to a canvas",
        "By using a server-side rendering engine"
      ],
      "answer": 2
    },
    {
      "question":
          "What is the purpose of the pubspec.yaml file in a Flutter project?",
      "options": [
        "Managing application dependencies",
        "Defining database models",
        "Configuring server settings",
        "Storing user session data"
      ],
      "answer": 0
    },
    {
      "question": "Q. What is hot reload in Flutter?",
      "options": [
        "A feature to quickly stop and start the app",
        "A feature to change code and see updates without restarting the app",
        "A function to optimize app performance",
        "A tool for logging errors in real time"
      ],
      "answer": 1
    },
    {
      "question": "Q. How is navigation handled between screens in Flutter?",
      "options": [
        "Using an API",
        "Using URL routing",
        "Using the Navigator class",
        "Using an intent system like Android"
      ],
      "answer": 2
    },
    {
      "question": "Q. What is a Future in Flutter?",
      "options": [
        "A widget to handle animations",
        "A class to handle asynchronous operations",
        "A database interface",
        "A layout widget for delayed rendering"
      ],
      "answer": 1
    },
    {
      "question": "Q. What is BuildContext used for in Flutter?",
      "options": [
        "To manage user sessions",
        "To access the location in the widget tree",
        "To store global app state",
        "To monitor network connections"
      ],
      "answer": 1
    },
    {
      "question": "Q. What is Dart's async and await used for?",
      "options": [
        "To run tasks in the background",
        "To handle exceptions",
        "To perform asynchronous operations",
        "To manage network requests"
      ],
      "answer": 2
    },
  ];

  int selectedAnswerIndex = -1;

  Color borderColor(int answerIndex) {
    if (selectedAnswerIndex != -1) {
      if (questions[qNum]["answer"] == answerIndex) {
        return const Color.fromARGB(255, 6, 106, 10);
      } else if (answerIndex == selectedAnswerIndex) {
        return const Color.fromARGB(255, 112, 12, 5);
      } else {
        return const Color.fromARGB(0, 0, 0, 0);
      }
    } else {
      return const Color.fromARGB(0, 0, 0, 0);
    }
  }

  WidgetStateProperty<Color?> checkAnswer(int answerIndex) {
    if (selectedAnswerIndex != -1) {
      if (questions[qNum]["answer"] == answerIndex) {
        return const WidgetStatePropertyAll(Color.fromARGB(255, 85, 173, 88));
      } else if (answerIndex == selectedAnswerIndex) {
        return const WidgetStatePropertyAll(Color.fromARGB(255, 238, 84, 73));
      } else {
        return const WidgetStatePropertyAll(null);
      }
    } else {
      return const WidgetStatePropertyAll(null);
    }
  }

  bool questionPage = true;
  int scoreCounter = 0;

  Scaffold scaffoldController() {
    if (questionPage == true) {
      return Scaffold(
        //backgroundColor: const Color.fromARGB(255, 255, 245, 238),
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Container(
            alignment: Alignment.centerLeft,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF00FFD1), // Light Cyan
                  Color(0xFF0099FF),
                ],
                begin: Alignment.bottomRight,
                end: Alignment.topCenter,
              ),
            ),
            child: AppBar(
              //centerTitle: true,
              backgroundColor: Colors.blue,
              title: const Text(
                "Quiz App",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: "Georgia",
                  fontWeight: FontWeight.w900,
                  fontSize: 30,
                ),
              ),
            ),
          ),
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF00FFD1), // Light Cyan
                Color(0xFF0099FF),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            children: [
              const SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // const SizedBox(
                  //   width: 100,
                  // ),
                  Text(
                    "Question : ${qNum + 1}/${questions.length}",
                    style: const TextStyle(
                      color: Color.fromARGB(255, 75, 75, 75),
                      fontWeight: FontWeight.w700,
                      fontSize: 25,
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 50,
              ),
              Container(
                height: 120,
                width: 400,
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: const Color.fromARGB(255, 44, 144, 216),
                  border: Border.all(
                    color: const Color.fromARGB(255, 5, 91, 161),
                    width: 3,
                  ),
                ),
                child: Text(
                  questions[qNum]["question"],
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 28),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              SizedBox(
                width: 400,
                child: ElevatedButton(
                  onPressed: () {
                    if (selectedAnswerIndex == -1) {
                      if (questions[qNum]["answer"] == 0) {
                        scoreCounter++;
                      }
                      selectedAnswerIndex = 0;
                      setState(() {});
                    }
                  },
                  iconAlignment: IconAlignment.start,
                  style: ButtonStyle(
                    padding: WidgetStateProperty.all<EdgeInsets>(
                        const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10)),
                    backgroundColor: checkAnswer(0),
                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(
                          color: borderColor(0),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "A. ${questions[qNum]["options"][0]}",
                      style: const TextStyle(
                          color: Colors.black,
                          fontSize: 22,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              SizedBox(
                width: 400,
                child: ElevatedButton(
                  style: ButtonStyle(
                    padding: WidgetStateProperty.all<EdgeInsets>(
                        const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10)),
                    backgroundColor: checkAnswer(1),
                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(
                          color: borderColor(1),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                  onPressed: () {
                    if (selectedAnswerIndex == -1) {
                      if (questions[qNum]["answer"] == 1) {
                        scoreCounter++;
                      }
                      selectedAnswerIndex = 1;
                      setState(() {});
                    }
                  },
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "B. ${questions[qNum]["options"][1]}",
                      style: const TextStyle(
                          color: Colors.black,
                          fontSize: 22,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              SizedBox(
                width: 400,
                child: ElevatedButton(
                  style: ButtonStyle(
                    padding: WidgetStateProperty.all<EdgeInsets>(
                        const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10)),
                    backgroundColor: checkAnswer(2),
                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(
                          color: borderColor(2),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                  onPressed: () {
                    if (selectedAnswerIndex == -1) {
                      if (questions[qNum]["answer"] == 2) {
                        scoreCounter++;
                      }
                      selectedAnswerIndex = 2;
                      setState(() {});
                    }
                  },
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "C. ${questions[qNum]["options"][2]}",
                      style: const TextStyle(
                          color: Colors.black,
                          fontSize: 22,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              SizedBox(
                width: 400,
                child: ElevatedButton(
                  style: ButtonStyle(
                    padding: WidgetStateProperty.all<EdgeInsets>(
                        const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10)),
                    backgroundColor: checkAnswer(3),
                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(
                          color: borderColor(3),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                  onPressed: () {
                    if (selectedAnswerIndex == -1) {
                      if (questions[qNum]["answer"] == 3) {
                        scoreCounter++;
                      }
                      selectedAnswerIndex = 3;
                      setState(() {});
                    }
                  },
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "D. ${questions[qNum]["options"][3]}",
                      style: const TextStyle(
                          color: Colors.black,
                          fontSize: 22,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            if (qNum < questions.length - 1) {
              if (selectedAnswerIndex != -1) {
                qNum++;
                selectedAnswerIndex = -1;
                // if (selectedAnswerIndex == questions[qNum]["answer"]) {
                //   scoreCounter++;
                // }
                setState(() {});
              }
            } else {
              questionPage = false;
              setState(() {});
            }
          },
          backgroundColor: Colors.black,
          child: const Text(
            "next",
            style: TextStyle(
                color: Colors.white, fontSize: 17, fontWeight: FontWeight.w500),
          ),
        ),
      );
    } else {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text(
            "Result",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w700,
              fontSize: 30,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.white70,
        ),
        body: Center(
          child: Column(
            children: [
              const SizedBox(
                height: 70,
              ),
              SizedBox(
                height: 250,
                width: 250,
                child: Image.network(
                  "https://static.vecteezy.com/system/resources/previews/009/326/570/non_2x/winner-trophy-cup-icon-laurel-wreath-with-trophy-icon-winner-trophy-symbol-laurel-wreath-with-trophy-sign-vector.jpg",
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              const Text(
                "!! Congratulations !! ",
                style: TextStyle(
                    fontSize: 28,
                    fontFamily: "pacifico",
                    fontWeight: FontWeight.w900,
                    color: Color.fromARGB(255, 162, 24, 70)),
              ),
              const SizedBox(
                height: 30,
              ),
              Text(
                "Score : $scoreCounter/${questions.length}   ",
                style: const TextStyle(
                    fontFamily: "georgia",
                    fontSize: 28,
                    fontWeight: FontWeight.w800),
              ),
              const SizedBox(
                height: 40,
              ),
              ElevatedButton(
                onPressed: () {
                  questionPage = true;
                  qNum = 0;
                  selectedAnswerIndex = -1;
                  scoreCounter = 0;
                  setState(() {});
                },
                style: ButtonStyle(
                  fixedSize: const WidgetStatePropertyAll(
                    Size(200, 40),
                  ),
                  backgroundColor: const WidgetStatePropertyAll(Colors.blue),
                  shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                child: const Text(
                  "Reset",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w300),
                ),
              )
            ],
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: scaffoldController(),
    );
  }
}
