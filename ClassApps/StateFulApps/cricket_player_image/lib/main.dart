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
    "https://www.sacricketmag.com/wp-content/uploads/2021/11/Rohit-Sharma-India-1024x677.jpg",
    "https://akm-img-a-in.tosshub.com/sites/dailyo/resources/202207/ms-dhoni-edited070722013442.jpeg",
    "https://todaybirthday.in/wp-content/uploads/2019/06/Sachin-tendulkar-7infi.jpg",
    "https://2.bp.blogspot.com/-eB4NFDxXXxI/WDLqbtgi6fI/AAAAAAAAAW0/qj_nkYjN4pAgul9e9tysRcnj8yda7UCDwCLcB/s1600/Yuvraj%2BSingh%2BImages-hd.jpg"
  ];

  List<String> backgroundImg = [
    'https://w0.peakpx.com/wallpaper/196/34/HD-wallpaper-virat-kohli-in-blue-jersey-virat-kohli-blue-indian-cricket-king-kohli-sports.jpg',
    'https://wallpapercave.com/wp/wp5191038.jpg',
    'https://wallpapercave.com/wp/wp7881104.jpg',
    'https://wallpaperaccess.com/full/1408505.jpg',
    'https://wallpapercave.com/wp/wp7818467.jpg',
  ];

  List<Map> players = [
    {
      'Name': 'Virat Kohli',
      'Jersey No': "18",
      'Title': 'KING 👑 ',
      '50/100': '140/80',
      'Best Knock': '183 vs Pakistan, 2012 Asia Cup'
    },
    {
      'Name': 'Rohit Sharma',
      'Jersey No': "45",
      'Title': 'Hitman',
      '50/100': '53/31',
      'Best Knock': '264 vs Sri Lanka, 2014 (ODI)'
    },
    {
      'Name': 'MS Dhoni',
      'Jersey No': "7",
      'Title': 'Captain Cool',
      '50/100': '73/16',
      'Best Knock': '183* vs Sri Lanka, 2005 (ODI)'
    },
    {
      'Name': 'Sachin Tendulkar',
      'Jersey No': "10",
      'Title': 'God',
      '50/100': '164/100',
      'Best Knock': '200* vs South Africa, 2010 (ODI)'
    },
    {
      'Name': 'Yuvraj Singh',
      'Jersey No': "12",
      'Title': 'Yuvi',
      '50/100': '52/17',
      'Best Knock': '150 vs England, 2017 (ODI)'
    },
  ];

  int index = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Cricketers",
            style: TextStyle(
              fontWeight: FontWeight.w700,
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 36, 212, 236),
        ),
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.cover,
              opacity: 0.5,
              image: NetworkImage(
                backgroundImg[index],
              ),
            ),
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // const SizedBox(
                //   width: 40,
                // ),
                SizedBox(
                  width: 60,
                  height: 50,
                  child: ElevatedButton(
                    iconAlignment: IconAlignment.start,
                    onPressed: () {
                      if (index > 0) {
                        index--;
                      } else {
                        index = imageList.length - 1;
                      }
                      setState(() {});
                    },
                    style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                          //Color.fromARGB(255, 30, 66, 185),
                          Colors.transparent),
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios,
                      size: 35,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 5,
                ),
                Container(
                  height: 495,
                  width: 270,
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3), // Shadow color
                        spreadRadius: 7, // Increase to make the shadow larger
                        blurRadius: 10, // Controls the blur of the shadow
                        offset: const Offset(
                            0, 10), // Position the shadow below the container
                      ),
                    ],
                    color: Colors.cyan,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 270,
                        width: 270,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: const Color.fromARGB(0, 170, 28, 28),
                        ),
                        child: ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft:
                                Radius.circular(20), // Round top-left corner
                            topRight: Radius.circular(20),
                          ),
                          child: Image.network(
                            imageList[index],
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Container(
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Name: ${players[index]["Name"]}",
                                style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: "georgia"),
                              ),
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Container(
                              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Jersey No: ${players[index]["Jersey No"]}",
                                style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: "georgia"),
                              ),
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Container(
                              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Title: ${players[index]["Title"]}",
                                style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: "georgia"),
                              ),
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Container(
                              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "50/100: ${players[index]["50/100"]}",
                                style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: "georgia"),
                              ),
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Container(
                              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Best Knock: ${players[index]["Best Knock"]}",
                                style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: "georgia"),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(
                  width: 5,
                ),
                SizedBox(
                  width: 60,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if (index < imageList.length - 1) {
                        index++;
                      } else {
                        index = 0;
                      }
                      setState(() {});
                    },
                    style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Colors.transparent,
                      ),
                    ),
                    child: const Icon(
                      Icons.arrow_forward_ios,
                      size: 35,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
