import "package:flutter/material.dart";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ColumnScroll(),
    );
  }
}

class ColumnScroll extends StatefulWidget {
  const ColumnScroll({super.key});

  @override
  State createState() => _ColumnScroll();
}

class _ColumnScroll extends State {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Column with scroll"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        child: SizedBox(
          //width: MediaQuery.of(context).size.width,
          child: Column(
            //mainAxisSize: MainAxisSize.max,
            children: [
              SizedBox(
                height: 200,
                //width: 300,
                child: Image.network(
                  "https://wallpaperaccess.com/full/251722.jpg",
                  fit: BoxFit.cover,
                ),
              ),
              const Row(
                children: [
                  SizedBox(
                    width: 45,
                  ),
                  Icon(
                    Icons.favorite,
                    color: Colors.red,
                  ),
                  Icon(
                    Icons.comment,
                    color: Colors.grey,
                  ),
                  Icon(Icons.share),
                ],
              ),
              SizedBox(
                height: 200,
                width: 300,
                child: Image.network(
                  "https://www.pixelstalk.net/wp-content/uploads/2016/07/Nature-wallpapers-hd-backgroud-1080p.jpg",
                  fit: BoxFit.cover,
                ),
              ),
              const Row(
                children: [
                  SizedBox(
                    width: 45,
                  ),
                  Icon(
                    Icons.favorite,
                    color: Colors.red,
                  ),
                  Icon(
                    Icons.comment,
                    color: Colors.grey,
                  ),
                  Icon(Icons.share),
                ],
              ),
              SizedBox(
                height: 200,
                width: 300,
                child: Image.network(
                  "https://wallpapers.com/images/file/image-background-i6gx0lrv6r0sep9t.jpg",
                  fit: BoxFit.cover,
                ),
              ),
              const Row(
                children: [
                  SizedBox(
                    width: 45,
                  ),
                  Icon(
                    Icons.favorite,
                    color: Colors.red,
                  ),
                  Icon(
                    Icons.comment,
                    color: Colors.grey,
                  ),
                  Icon(Icons.share),
                ],
              ),
              SizedBox(
                height: 200,
                width: 300,
                child: Image.network(
                  "http://wallpapercave.com/wp/8Ww0M0U.jpg",
                  fit: BoxFit.cover,
                ),
              ),
              const Row(
                children: [
                  SizedBox(
                    width: 45,
                  ),
                  Icon(
                    Icons.favorite,
                    color: Colors.red,
                  ),
                  Icon(
                    Icons.comment,
                    color: Colors.grey,
                  ),
                  Icon(Icons.share),
                ],
              ),
              SizedBox(
                height: 200,
                width: 300,
                child: Image.network(
                  "https://tse2.mm.bing.net/th?id=OIP.p9ttRrlDz5kM92lkqAg9mQHaEK&pid=Api&P=0&h=180",
                  fit: BoxFit.cover,
                ),
              ),
              const Row(
                children: [
                  SizedBox(
                    width: 45,
                  ),
                  Icon(
                    Icons.favorite,
                    color: Colors.red,
                  ),
                  Icon(
                    Icons.comment,
                    color: Colors.grey,
                  ),
                  Icon(Icons.share),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
