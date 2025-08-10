import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Page12 extends StatelessWidget {
  const Page12({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Page12',
      home: const MyHomePage(title: 'Page12'),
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
      backgroundColor: Color(0xff8D78FF),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100),
        child: AppBar(
          backgroundColor: Color(0xFFFFB300),
          automaticallyImplyLeading: false,
          flexibleSpace: Stack(
            children: [
              Center(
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
                        'My Trips',
                        style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Color(0xffffffff)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.5),
                            offset: const Offset(5, 5),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                        color: Color(0xff89D1ff),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Center(
                        child: Column(
                          spacing: 15,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'Packing List Organizer',
                              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xffffffff)),
                            ),
                            Center(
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
                                          "",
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
