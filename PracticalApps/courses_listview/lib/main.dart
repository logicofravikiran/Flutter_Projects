import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CoursesListview(),
    );
  }
}

class CoursesListview extends StatefulWidget {
  const CoursesListview({super.key});

  @override
  State<StatefulWidget> createState() => _CoursesListviewState();
}

class _CoursesListviewState extends State<CoursesListview> {
  List<Map> courses = [
    {
      "title": "Data Science",
      "description":
          "Unlock the power of data with hands-on analytics and visualization techniques.",
      "tags": ["#Analytics", "#DataVisualization"]
    },
    {
      "title": "AI & ML",
      "description":
          "Master intelligent systems and machine learning algorithms driving future innovation.",
      "tags": ["#ArtificialIntelligence", "#MachineLearning"]
    },
    {
      "title": "Big Data",
      "description":
          "Harness large-scale data processing and storage solutions for the modern data-driven world.",
      "tags": ["#DataEngineering", "#LargeScaleProcessing"]
    },
    {
      "title": "DevOps",
      "description":
          "Learn the seamless integration of development and operations for faster, efficient delivery.",
      "tags": ["#Automation", "#ContinuousIntegration"]
    },
    {
      "title": "Cybersecurity",
      "description":
          "Protect digital assets with in-depth knowledge of cybersecurity tools and strategies.",
      "tags": ["#InformationSecurity", "#NetworkProtection"]
    },
    {
      "title": "Cloud Computing",
      "description":
          "Explore the flexibility of cloud infrastructure and deploy scalable applications globally.",
      "tags": ["#CloudInfrastructure", "#ScalableSolutions"]
    },
    {
      "title": "Blockchain",
      "description":
          "Dive into decentralized ledgers and the tech behind cryptocurrency and smart contracts.",
      "tags": ["#Cryptocurrency", "#Decentralization"]
    },
    {
      "title": "Web Development",
      "description":
          "Build dynamic, responsive websites from scratch using the latest web technologies.",
      "tags": ["#FrontendDevelopment", "#BackendDevelopment"]
    },
    {
      "title": "IoT (Internet of Things)",
      "description":
          "Connect the physical world to the internet with IoT development and automation.",
      "tags": ["#SmartDevices", "#IoTDevelopment"]
    },
    {
      "title": "Full-Stack Development",
      "description":
          "Become a versatile developer by mastering both front-end and back-end technologies.",
      "tags": ["#FullStackDeveloper", "#WebTechnologies"]
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 2,
        title: const Text(
          "Recommended",
          style: TextStyle(
              color: Color.fromARGB(255, 6, 45, 80),
              fontWeight: FontWeight.bold,
              fontSize: 27),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(
            height: 10,
          ),
          Container(
            width: 400,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.all(10),
            child: const Text(
              "Start a new career",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Container(
            //height: 40,
            alignment: Alignment.centerLeft,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  const SizedBox(
                    width: 20,
                  ),
                  Container(
                    padding: const EdgeInsets.all(9),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "Data Science",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 15,
                  ),
                  Container(
                    padding: const EdgeInsets.all(9),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 209, 220, 231),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "Machine Learning",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 15,
                  ),
                  Container(
                    padding: const EdgeInsets.all(9),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 209, 220, 231),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "AI & ML",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 15,
                  ),
                  Container(
                    padding: const EdgeInsets.all(9),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 209, 220, 231),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "BIG DATA",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height - 202,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: courses.length,
              itemBuilder: (context, index) {
                return Container(
                  // width: 100,
                  margin:
                      const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color.fromARGB(255, 244, 231, 231),
                  ),
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Container(
                        height: 140,
                        width: 140,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child:
                            Image.asset("assets/code.jpg", fit: BoxFit.cover),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Container(
                        width: 190,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 230,
                              child: Text(
                                courses[index]["title"],
                                style: const TextStyle(
                                    fontSize: 25, fontWeight: FontWeight.w800),
                              ),
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            const SizedBox(
                              child: Text(
                                "Harvard University",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            SizedBox(
                              // alignment: Alignment.centerLeft,
                              width: 230,
                              //height: 120,
                              child: Text(
                                maxLines: 2,
                                courses[index]['description'],
                                style: const TextStyle(
                                    overflow: TextOverflow.ellipsis,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15),
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            SizedBox(
                              width: 230,
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(5),
                                      margin: const EdgeInsets.only(right: 5),
                                      decoration: BoxDecoration(
                                        color: const Color.fromARGB(
                                            255, 173, 194, 213),
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      child: Text(
                                        courses[index]["tags"][0],
                                        style: const TextStyle(
                                          color: Color.fromARGB(255, 6, 45, 80),
                                          fontWeight: FontWeight.w800,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.all(5),
                                      margin: const EdgeInsets.only(right: 5),
                                      decoration: BoxDecoration(
                                        color: const Color.fromARGB(
                                            255, 173, 194, 213),
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      child: Text(
                                        courses[index]["tags"][1],
                                        style: const TextStyle(
                                          color: Color.fromARGB(255, 6, 45, 80),
                                          fontWeight: FontWeight.w800,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
