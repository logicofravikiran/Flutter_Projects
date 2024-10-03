import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

void main(List<String> args) {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp();

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NetflixDemo(),
    );
  }
}

class NetflixDemo extends StatefulWidget {
  const NetflixDemo({super.key});

  @override
  State<NetflixDemo> createState() => _NetflixDemoState();
}

class _NetflixDemoState extends State<NetflixDemo> {
  int counter = 1;

  @override
  Widget build(BuildContext context) {
    return scaffoldDecider();
  }

  Scaffold scaffoldDecider() {
    switch (counter) {
      case 1:
        {
          return q1();
        }
      case 2:
        {
          return q2();
        }
      case 3:
        {
          return q3();
        }
      case 4:
        {
          return q4();
        }
      case 5:
        {
          return q5();
        }
      case 6:
        {
          return q6();
        }
      case 7:
        {
          return q7();
        }
      case 8:
        {
          return q8();
        }
      case 9:
        {
          return q9();
        }
      case 10:
        {
          counter = 1;
          return q10();
        }
      default:
        {
          return q1();
        }
    }
  }

  Scaffold q1() {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Question 1",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30,
            color: Colors.brown,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 30, 233, 47),
        actions: const [
          Icon(
            Icons.notifications,
            size: 30,
          ),
          Icon(
            Icons.timer,
            size: 30,
          )
        ],
      ),
      body: const Center(
        child: Text(
          "Create an AppBar add a title and add any 2 icons at the end of the appbar and give color to the AppBar.",
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter++;
          setState(() {});
        },
        child: const Icon(Icons.arrow_forward),
      ),
    );
  }

  Scaffold q2() {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Question 2"),
        backgroundColor: const Color.fromARGB(255, 233, 30, 192),
        centerTitle: true,
        actions: const [
          Icon(
            Icons.notifications,
          ),
        ],
      ),
      body: const Center(
        child: Text(
          "Create an AppBar, give an Icon at the end of the app bar, and give a title in the middle of the appbar.",
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter++;
          setState(() {});
        },
        child: const Icon(Icons.arrow_forward),
      ),
    );
  }

  Scaffold q3() {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hello Core2web"),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          height: 200,
          width: 360,
          decoration: const BoxDecoration(color: Colors.blue),
          child: const Text(
            "3. Create a screen with a deep purple app bar titled 'Hello Core2web' and in the centre of the body create a blue container with (width: 360, height: 200).",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter++;
          setState(() {});
        },
        child: const Icon(Icons.arrow_forward),
      ),
    );
  }

  Scaffold q4() {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Question 4"),
        backgroundColor: const Color.fromARGB(255, 71, 30, 233),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 150,
              width: 150,
              color: Colors.pink,
            ),
            const SizedBox(
              height: 30,
            ),
            Container(
              height: 150,
              width: 150,
              color: Colors.yellow,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter++;
          setState(() {});
        },
        child: const Icon(Icons.arrow_forward),
      ),
    );
  }

  Scaffold q5() {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Question 5"),
        backgroundColor: const Color.fromARGB(255, 30, 152, 233),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 150,
              width: 150,
              child: Image.network(
                "https://wallpaperaccess.com/full/504997.jpg",
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            SizedBox(
              height: 150,
              width: 150,
              child: Image.network(
                "https://wallpaperaccess.com/full/564782.jpg",
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            SizedBox(
              height: 150,
              width: 150,
              child: Image.network(
                "https://static.toiimg.com/photo/85067832/puri.jpg?width=748&resize=4",
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter++;
          setState(() {});
        },
        child: const Icon(Icons.arrow_forward),
      ),
    );
  }

  Scaffold q6() {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Question 6"),
        backgroundColor: Color.fromARGB(255, 152, 135, 148),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              width: 500,
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.amber,
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.blue,
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.blueGrey,
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.brown,
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.cyan,
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.deepOrange,
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.deepPurple,
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.green,
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.grey,
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.indigo,
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.lightGreen,
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.lime,
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.orange,
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.pink,
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.teal,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter++;
          setState(() {});
        },
      ),
    );
  }

  Scaffold q7() {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Question 7"),
        backgroundColor: const Color.fromARGB(255, 233, 30, 192),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height,
            ),
            SizedBox(
              width: 150,
              height: 150,
              child: Image.network(
                "https://wallpaperaccess.com/full/504997.jpg",
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(
              width: 20,
            ),
            SizedBox(
              width: 150,
              height: 150,
              child: Image.network(
                "https://wallpaperaccess.com/full/564782.jpg",
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(
              width: 20,
            ),
            SizedBox(
              width: 150,
              height: 150,
              child: Image.network(
                "https://static.toiimg.com/photo/85067832/puri.jpg?width=748&resize=4",
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(
              width: 20,
            ),
            SizedBox(
              width: 150,
              height: 150,
              child: Image.network(
                "http://www.bontravelindia.com/wp-content/uploads/2021/09/Kedarnath-Mandir.jpg",
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(
              width: 20,
            ),
            SizedBox(
              width: 150,
              height: 150,
              child: Image.network(
                "https://media.cntraveler.com/photos/59036340332aee5e4e8a4e85/master/pass/Seigantoji-GettyImages-629582997.jpg",
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter++;
          setState(() {});
        },
        child: const Icon(Icons.arrow_forward),
      ),
    );
  }

  Scaffold q8() {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Question 8"),
        backgroundColor: Color.fromARGB(255, 208, 100, 100),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          width: 300,
          height: 300,
          decoration: BoxDecoration(
            color: Colors.yellow,
            border: Border.all(
              color: Colors.red,
              width: 3,
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter++;
          setState(() {});
        },
        child: const Icon(Icons.arrow_forward),
      ),
    );
  }

  Scaffold q9() {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Question 9"),
        backgroundColor: Color.fromARGB(255, 233, 138, 30),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          width: 300,
          height: 300,
          decoration: BoxDecoration(
            color: Colors.yellow,
            border: Border.all(
              color: Colors.red,
              width: 3,
            ),
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter++;
          setState(() {});
        },
        child: const Icon(Icons.arrow_forward),
      ),
    );
  }

  Scaffold q10() {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Question 10"),
        backgroundColor: const Color.fromARGB(255, 233, 30, 192),
      ),
      body: Center(
        child: Container(
          width: 300,
          height: 300,
          decoration: BoxDecoration(
              color: Colors.yellow,
              border: Border.all(
                color: Colors.red,
                width: 3,
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              )),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter++;
          setState(() {});
        },
        child: const Icon(Icons.arrow_forward),
      ),
    );
  }
}
