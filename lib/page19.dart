import 'package:flutter/material.dart';
import 'package:mad_project_kk_ra/page3.dart';


class Page19 extends StatelessWidget {
  const Page19({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Page19',
      home: const MyHomePage(title: 'Page19'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  List<Map<String, String>> bookmarks = [
    {
      "number": "1",
      "name": "Bookmark_1",
      "description": "Item Link and Item Type.",

    },
    {
      "number": "2",
      "name": "Bookmark_2",
      "description": "Item Link and Item Type.",

    },
    {
      "number": "3",
      "name": "Bookmark_3",
      "description": "Item Link and Item Type.",

    },
    {
      "number": "4",
      "name": "Bookmark_4",
      "description": "Item Link and Item Type.",

    },
  ];

  List<bool> showDetails = [false, false, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff89D1ff),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100),
        child: AppBar(
          backgroundColor: Color(0xFFFFB300),
          automaticallyImplyLeading: false,
          flexibleSpace: Stack(
            children: [
              Center(
                child: InkWell(
                  onTap: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder:(context)=>Page3()),
                    );
                  } ,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 25),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: Image.asset(
                        "assets/images/Picture2.jpg",
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 46,
                left: 26,
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.menu,
                    color: Color(0xFFEBF8FF),
                    size: 50,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          color: Color(0xFFFFB300),
          child: Padding(
            padding: const EdgeInsets.only(top: 18.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
                color: Color(0xff7858ff),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 28.0,
                      right: 28.0,
                      top: 36.0,
                      bottom: 20,
                    ),
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        'Bookmarks',
                        style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Color(0xffffffff)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha:0.2),
                            offset: const Offset(0, -5), // top shadow
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                          BoxShadow(
                            color: Color(0x47ffffff).withValues(alpha:0.2),
                            offset: const Offset(5, 0), // bottom shadow
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                        color: const Color(0xff89D1ff),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(25),
                          topRight: Radius.circular(25),
                          bottomLeft: Radius.circular(0),
                          bottomRight: Radius.circular(0),
                        ),
                      ),

                      child: Center(
                        child: Column(
                          spacing: 15,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 50.0),
                              child: Column(
                                children: List.generate(bookmarks.length, (index) {
                                  final trip = bookmarks[index];
                                  return Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(top:15.0, bottom:10),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            CircleAvatar(
                                              backgroundColor: Colors.white,
                                              child: Text(
                                                trip["number"]!,
                                                style: TextStyle(fontWeight: FontWeight.bold),
                                              ),
                                            ),
                                            SizedBox(width: 10),

                                            SizedBox(
                                              width: 200,
                                              height: 40,
                                              child: ElevatedButton(
                                                style: ElevatedButton.styleFrom(
                                                  shape: StadiumBorder(),
                                                  backgroundColor: Colors.white,
                                                  foregroundColor: Colors.black,
                                                  padding: EdgeInsets.zero,
                                                ),
                                                onPressed: () {
                                                  setState(() {
                                                    showDetails[index] = !showDetails[index];
                                                  });
                                                },
                                                child: Text(trip["name"]!, textAlign: TextAlign.center),
                                              ),
                                            ),
                                            SizedBox(width: 10),

                                            SizedBox(
                                              width: 95,
                                              height: 60,
                                              child: Container(
                                                padding: EdgeInsets.symmetric(horizontal: 1, vertical: 1),
                                                decoration: BoxDecoration(
                                                  color: Colors.green,
                                                  borderRadius: BorderRadius.circular(5),
                                                ),
                                                child: TextButton(
                                                  onPressed: (){},
                                                  child: Text(
                                                    textAlign: TextAlign.center,
                                                    "Go to Bookmark",
                                                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      if (showDetails[index])
                                        Padding(
                                          padding: const EdgeInsets.only(bottom: 20.0),
                                          child: Container(
                                            width: 300,
                                            padding: EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            child: Text(trip["description"]!),
                                          ),
                                        )
                                    ],
                                  );
                                }),
                              ),
                            ),



                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
