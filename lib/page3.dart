import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mad_project_kk_ra/page4.dart';
import 'package:mad_project_kk_ra/page13.dart';
import 'package:mad_project_kk_ra/page14.dart';
import 'package:mad_project_kk_ra/page19.dart';


class Page3 extends StatelessWidget {
  const Page3({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'page3',
      home: const MyHomePage(title: 'page3'),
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
  List<Map<String, dynamic>> checklist = [
    {"text": "Need to check grp", "isChecked": false},
    {"text": "Add abc to trip 2", "isChecked": true},
    {"text": "Verify packing list of trip 1", "isChecked": false},
  ];

  bool addMode = false;
  bool deleteMode = false;
  int? selectedIndex;
  TextEditingController textController = TextEditingController();

  void startAddMode() {
    setState(() {
      addMode = true;
      deleteMode = false;
      textController.clear();
    });
  }

  void startDeleteMode() {
    setState(() {
      deleteMode = true;
      addMode = false;
      selectedIndex = null;
    });
  }

  void confirmAction() {
    setState(() {
      if (addMode) {
        if (textController.text.trim().isNotEmpty) {
          checklist.add({
            "text": textController.text.trim(),
            "isChecked": false,
          });
        }
        addMode = false;
      } else if (deleteMode && selectedIndex != null) {
        checklist.removeAt(selectedIndex!);
        deleteMode = false;
        selectedIndex = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff8d78ff),
      //FF7858FF
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100),
        child: AppBar(
          backgroundColor: Color(0xFFFFB300),
          automaticallyImplyLeading: false, // Disable default back button
          flexibleSpace: Stack(
            children: [
              // Centered Image
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 25),
                  // vertically center the image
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
              // Back button on the left
              Positioned(
                top: 46,
                left: 26,
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.menu, color: Color(0xFFEBF8FF), size: 50),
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
                color: Color(0xff8d78ff),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 28.0,
                      right: 28.0,
                      top: 40.0,
                      bottom: 24,
                    ),
                    child: Text(
                      "DASHBOARD",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 10,
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Center(
                            child: Wrap(
                              spacing: 20,
                              runSpacing: 20,
                              alignment: WrapAlignment.center,
                              children: [
                                SizedBox(
                                  width: 165,
                                  height: 60,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => Page4()),
                                      );
                                    },
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: Color(0xFF4C37B8),
                                      minimumSize: Size(160, 50),
                                    ),
                                    child: Text(
                                      "My Trips",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFFEBF8FF),
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 165,
                                  height: 60,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => Page13()),
                                      );
                                    },
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: Color(0xFF4C37B8),
                                      minimumSize: Size(160, 50),
                                    ),
                                    child: Text(
                                      "Explore Destinations",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFFEBF8FF),
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 165,
                                  height: 60,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => Page14()),
                                      );
                                    },
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: Color(0xFF4C37B8),
                                      minimumSize: Size(160, 50),
                                    ),
                                    child: Text(
                                      "Tour Packages",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFFEBF8FF),
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 165,
                                  height: 60,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => Page19()),
                                      );
                                    },
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: Color(0xFF4C37B8),
                                      minimumSize: Size(160, 50),
                                    ),
                                    child: Text(
                                      "Bookmarks",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFFEBF8FF),
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(top: 30.0),
                          child: Container(
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.5),
                                  // Shadow color and opacity
                                  offset: const Offset(5, 5),
                                  // X and Y offset of the shadow
                                  blurRadius: 10,
                                  // How blurry the shadow is
                                  spreadRadius: 2, // How far the shadow spreads
                                ),
                              ],
                              color: Color(0xFFFFB300),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            //color: Color(0xFF7858FF),
                            child: Center(
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      top: 24.0,
                                      right: 24,
                                      bottom: 10,
                                      left: 24,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "My Check List",
                                          style: TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.w800,
                                            color: Color(0xFFEBF8FF),
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            IconButton(
                                              onPressed: startDeleteMode,
                                              icon: Icon(
                                                Icons.remove,
                                                color: Colors.white,
                                                size: 30,
                                              ),
                                              style: ButtonStyle(
                                                backgroundColor:
                                                    WidgetStateProperty.all(
                                                      Colors.red.withValues(
                                                        alpha: 0.8,
                                                      ),
                                                    ),
                                                // light translucent green
                                                shape: WidgetStateProperty.all(
                                                  const CircleBorder(), // bubble round shape
                                                ),
                                                shadowColor:
                                                    WidgetStateProperty.all(
                                                      Colors.black.withValues(
                                                        alpha: 0.5,
                                                      ),
                                                    ),
                                                // shadow color
                                                elevation:
                                                    WidgetStateProperty.all(
                                                      6,
                                                    ), // shadow depth
                                              ),
                                            ),

                                            IconButton(
                                              onPressed: startAddMode,
                                              icon: Icon(
                                                Icons.add,
                                                color: Colors.white,
                                                size: 30,
                                              ),
                                              style: ButtonStyle(
                                                backgroundColor:
                                                    WidgetStateProperty.all(
                                                      Colors.lightBlue
                                                          .withValues(
                                                            alpha: 0.8,
                                                          ),
                                                    ),
                                                // light translucent green
                                                shape: WidgetStateProperty.all(
                                                  const CircleBorder(), // bubble round shape
                                                ),
                                                shadowColor:
                                                    WidgetStateProperty.all(
                                                      Colors.black.withValues(
                                                        alpha: 0.5,
                                                      ),
                                                    ),
                                                // shadow color
                                                elevation:
                                                    WidgetStateProperty.all(
                                                      6,
                                                    ), // shadow depth
                                              ),
                                            ),

                                            TextButton(
                                              onPressed: confirmAction,
                                              style: TextButton.styleFrom(
                                                minimumSize: Size(38, 38),
                                                backgroundColor: Colors.green
                                                    .withValues(alpha: 0.8),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(25),
                                                ),
                                                shadowColor: Colors.black54,
                                                elevation: 6,
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 12,
                                                  vertical: 12,
                                                ),
                                              ),
                                              child: Text(
                                                "OK",
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.only(
                                      bottom: 13.0,
                                      left: 13.0,
                                    ),
                                    child: Column(
                                      children: [
                                        for (
                                          int i = 0;
                                          i < checklist.length;
                                          i++
                                        )
                                          GestureDetector(
                                            onTap: () {
                                              if (deleteMode) {
                                                setState(() {
                                                  selectedIndex = i;
                                                });
                                              } else {
                                                setState(() {
                                                  checklist[i]["isChecked"] =
                                                      !checklist[i]["isChecked"];
                                                });
                                              }
                                            },
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                vertical: 4,
                                                horizontal: 8,
                                              ),
                                              color:
                                                  deleteMode &&
                                                      selectedIndex == i
                                                  ? Colors.red.withValues(
                                                      alpha: 0.3,
                                                    )
                                                  : Colors.transparent,
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    checklist[i]["isChecked"]
                                                        ? Icons.check_box
                                                        : Icons
                                                              .check_box_outline_blank,
                                                    color:
                                                        checklist[i]["isChecked"]
                                                        ? Colors.green
                                                        : Colors.grey,
                                                    size: 30,
                                                  ),
                                                  SizedBox(width: 8),
                                                  Expanded(
                                                    child: Text(
                                                      checklist[i]["text"],
                                                      style: TextStyle(
                                                        fontSize: 18,
                                                        color: Color(
                                                          0xff0023bb,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(height: 30),
                                                ],
                                              ),
                                            ),
                                          ),
                                        if (addMode)
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 4,
                                              horizontal: 8,
                                            ),
                                            child: Row(
                                              children: [
                                                Icon(
                                                  Icons.check_box_outline_blank,
                                                  color: Colors.grey,
                                                  size: 30,
                                                ),
                                                SizedBox(width: 8),
                                                Expanded(
                                                  child: TextField(
                                                    controller: textController,
                                                    decoration: InputDecoration(
                                                      border:
                                                          OutlineInputBorder(),
                                                      hintText:
                                                          "Enter new item",
                                                      isDense: true,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(top: 30.0),
                          child: Container(
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.5),
                                  // Shadow color and opacity
                                  offset: const Offset(5, 5),
                                  // X and Y offset of the shadow
                                  blurRadius: 10,
                                  // How blurry the shadow is
                                  spreadRadius: 2, // How far the shadow spreads
                                ),
                              ],
                              color: Color(0xFFFFB300),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            //color: Color(0xFF7858FF),
                            child: Center(
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(24.0),
                                    child: Text(
                                      "Calendar",
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFFEBF8FF),
                                      ),
                                    ),
                                  ),

                                  SizedBox(
                                    height: 300,
                                    child: Text("{API here - Cal.com}"),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
