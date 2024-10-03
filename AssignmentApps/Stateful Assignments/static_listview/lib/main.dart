import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: StaticListview(),
    );
  }
}

class StaticListview extends StatefulWidget {
  const StaticListview({super.key});

  @override
  State createState() => _StaticListview();
}

class _StaticListview extends State {
  // bool isLiked = false;

  List<bool> isLiked = [false, false, false];

  bool isCommented = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Static Listview",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),
      body: ListView(
        children: [
          GestureDetector(
            child: commentBox(),
            onDoubleTap: () {
              isLiked[0] = true;
              setState(() {});
            },
          ),
          Row(
            children: [
              const SizedBox(
                width: 15,
              ),
              GestureDetector(
                child: Icon(
                  Icons.favorite,
                  color: likeColor(0),
                ),
                onTap: () {
                  if (isLiked[0] == true) {
                    isLiked[0] = false;
                  } else {
                    isLiked[0] = true;
                  }
                  setState(() {});
                },
              ),
              GestureDetector(
                child: const Icon(Icons.comment),
                onTap: () {
                  if (isCommented == false) {
                    isCommented = true;
                  } else {
                    isCommented = false;
                  }
                  setState(() {});
                },
              ),
              const Icon(Icons.share),
            ],
          ),
          Container(
            child: const Text(
              "     Photoholic world",
              style: TextStyle(
                fontFamily: "Georgia",
                color: Colors.blueGrey,
              ),
            ),
          ),
          GestureDetector(
            child: Image.network(
              "https://i1.wp.com/www.stugon.com/wp-content/uploads/2014/02/unsplash-free-stock-photo.jpg",
              fit: BoxFit.cover,
            ),
            onDoubleTap: () {
              isLiked[1] = true;
              setState(() {});
            },
          ),
          Row(
            children: [
              const SizedBox(
                width: 15,
              ),
              GestureDetector(
                child: Icon(
                  Icons.favorite,
                  color: likeColor(1),
                ),
                onTap: () {
                  if (isLiked[1] == true) {
                    isLiked[1] = false;
                  } else {
                    isLiked[1] = true;
                  }
                  setState(() {});
                },
              ),
              const Icon(Icons.comment),
              const Icon(Icons.share),
            ],
          ),
          Container(
            child: const Text(
              "    DOGO",
              style: TextStyle(
                fontFamily: "Georgia",
                color: Colors.blueGrey,
              ),
            ),
          ),
          GestureDetector(
            child: Image.network(
              "https://3.bp.blogspot.com/-4GLoODu7VWQ/UGvWATkT3qI/AAAAAAAACgQ/M-kADGRuyxs/s1600/birds-04.jpg",
              fit: BoxFit.cover,
            ),
            onDoubleTap: () {
              isLiked[2] = true;
              setState(() {});
            },
          ),
          Row(
            children: [
              const SizedBox(
                width: 15,
              ),
              GestureDetector(
                child: Icon(
                  Icons.favorite,
                  color: likeColor(2),
                ),
                onTap: () {
                  if (isLiked[2] == true) {
                    isLiked[2] = false;
                  } else {
                    isLiked[2] = true;
                  }
                  setState(() {});
                },
              ),
              const Icon(Icons.comment),
              const Icon(Icons.share),
            ],
          ),
          Container(
            child: const Text(
              "    Fly",
              style: TextStyle(
                fontFamily: "Georgia",
                color: Colors.blueGrey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color likeColor(int index) {
    if (isLiked[index] == true) {
      return Colors.red;
    } else {
      return Colors.black;
    }
  }

  Widget commentBox() {
    if (isCommented == true) {
      return Container(
        height: 300,
        child: const Column(
          children: [
            Text(
              "Comment Box",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
      );
    } else {
      return Image.network(
        "https://www.internetconsultancy.pro/wp-content/uploads/2017/06/esmee-holdijk-130494-e1496843169448.jpg",
        fit: BoxFit.cover,
      );
    }
  }
}
