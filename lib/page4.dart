import 'package:flutter/material.dart';
import 'package:mad_project_kk_ra/page3.dart';
import 'package:mad_project_kk_ra/page5.dart';
import 'package:mad_project_kk_ra/page6.dart';
import 'package:mad_project_kk_ra/page7.dart';
import 'package:mad_project_kk_ra/page8.dart';
import 'package:mad_project_kk_ra/page9.dart';
import 'package:mad_project_kk_ra/page10.dart';
import 'package:mad_project_kk_ra/page11.dart';
import 'package:mad_project_kk_ra/page12.dart';

class Page4 extends StatelessWidget {
  const Page4({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Page4',
      home: const MyHomePage(title: 'Page4'),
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
              InkWell(
                onTap:(){
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Page3()),
                  );
                } ,
                child: Center(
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
                      "My Trips",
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
                              runSpacing: 50,
                              alignment: WrapAlignment.center,
                              children: [

                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20.0),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.4), // darker shadow
                                        blurRadius: 20, // how soft the shadow is
                                        spreadRadius: 2, // makes shadow a bit larger
                                        offset: const Offset(0, 8), // moves shadow down for floating effect
                                      ),
                                    ],
                                  ),
                                  child: SizedBox(
                                    width: 260,
                                    height: 190,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => Page5()),
                                        );
                                      },
                                      style: ButtonStyle(
                                        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                          RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(20.0),
                                          ),
                                        ),
                                        backgroundColor: const WidgetStatePropertyAll(Color(0xFF4C37B8)),
                                        elevation: const WidgetStatePropertyAll(0), // disable default shadow
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(20.0),
                                            child: Image.asset(
                                              "assets/images/9.png",
                                              width: 190,
                                              height: 140,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          const Text(
                                            "Create Trip Plan",
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFFEBF8FF),
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20.0),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.4), // darker shadow
                                        blurRadius: 20, // how soft the shadow is
                                        spreadRadius: 2, // makes shadow a bit larger
                                        offset: const Offset(0, 8), // moves shadow down for floating effect
                                      ),
                                    ],
                                  ),
                                  child: SizedBox(
                                    width: 260,
                                    height: 190,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => Page7()),
                                        );
                                      },
                                      style: ButtonStyle(
                                        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                          RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(20.0),
                                          ),
                                        ),
                                        backgroundColor: const WidgetStatePropertyAll(Color(0xFF4C37B8)),
                                        elevation: const WidgetStatePropertyAll(0), // disable default shadow
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(20.0),
                                            child: Image.asset(
                                              "assets/images/8.png",
                                              width: 190,
                                              height: 140,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          const Text(
                                            "Add Trip Members",
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFFEBF8FF),
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20.0),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.4), // darker shadow
                                        blurRadius: 20, // how soft the shadow is
                                        spreadRadius: 2, // makes shadow a bit larger
                                        offset: const Offset(0, 8), // moves shadow down for floating effect
                                      ),
                                    ],
                                  ),
                                  child: SizedBox(
                                    width: 260,
                                    height: 190,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => Page6()),
                                        );
                                      },
                                      style: ButtonStyle(
                                        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                          RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(20.0),
                                          ),
                                        ),
                                        backgroundColor: const WidgetStatePropertyAll(Color(0xFF4C37B8)),
                                        elevation: const WidgetStatePropertyAll(0), // disable default shadow
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(20.0),
                                            child: Image.asset(
                                              "assets/images/10.png",
                                              width: 190,
                                              height: 140,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          const Text(
                                            "All Trips",
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFFEBF8FF),
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20.0),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.4), // darker shadow
                                        blurRadius: 20, // how soft the shadow is
                                        spreadRadius: 2, // makes shadow a bit larger
                                        offset: const Offset(0, 8), // moves shadow down for floating effect
                                      ),
                                    ],
                                  ),
                                  child: SizedBox(
                                    width: 260,
                                    height: 190,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => Page8()),
                                        );
                                      },
                                      style: ButtonStyle(
                                        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                          RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(20.0),
                                          ),
                                        ),
                                        backgroundColor: const WidgetStatePropertyAll(Color(0xFF4C37B8)),
                                        elevation: const WidgetStatePropertyAll(0), // disable default shadow
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(20.0),
                                            child: Image.asset(
                                              "assets/images/14.png",
                                              width: 190,
                                              height: 140,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          const Text(
                                            "Trip Chats",
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFFEBF8FF),
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20.0),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.4), // darker shadow
                                        blurRadius: 20, // how soft the shadow is
                                        spreadRadius: 2, // makes shadow a bit larger
                                        offset: const Offset(0, 8), // moves shadow down for floating effect
                                      ),
                                    ],
                                  ),
                                  child: SizedBox(
                                    width: 260,
                                    height: 190,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => Page9()),
                                        );
                                      },
                                      style: ButtonStyle(
                                        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                          RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(20.0),
                                          ),
                                        ),
                                        backgroundColor: const WidgetStatePropertyAll(Color(0xFF4C37B8)),
                                        elevation: const WidgetStatePropertyAll(0), // disable default shadow
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(20.0),
                                            child: Image.asset(
                                              "assets/images/16.jpg",
                                              width: 190,
                                              height: 140,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          const Text(
                                            "Expense Tracker",
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFFEBF8FF),
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20.0),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.4), // darker shadow
                                        blurRadius: 20, // how soft the shadow is
                                        spreadRadius: 2, // makes shadow a bit larger
                                        offset: const Offset(0, 8), // moves shadow down for floating effect
                                      ),
                                    ],
                                  ),
                                  child: SizedBox(
                                    width: 260,
                                    height: 190,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => Page11()),
                                        );
                                      },
                                      style: ButtonStyle(
                                        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                          RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(20.0),
                                          ),
                                        ),
                                        backgroundColor: const WidgetStatePropertyAll(Color(0xFF4C37B8)),
                                        elevation: const WidgetStatePropertyAll(0), // disable default shadow
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(20.0),
                                            child: Image.asset(
                                              "assets/images/12.png",
                                              width: 190,
                                              height: 140,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          const Text(
                                            "Itinerary Builder",
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFFEBF8FF),
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20.0),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.4), // darker shadow
                                        blurRadius: 20, // how soft the shadow is
                                        spreadRadius: 2, // makes shadow a bit larger
                                        offset: const Offset(0, 8), // moves shadow down for floating effect
                                      ),
                                    ],
                                  ),
                                  child: SizedBox(
                                    width: 260,
                                    height: 190,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => Page10()),
                                        );
                                      },
                                      style: ButtonStyle(
                                        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                          RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(20.0),
                                          ),
                                        ),
                                        backgroundColor: const WidgetStatePropertyAll(Color(0xFF4C37B8)),
                                        elevation: const WidgetStatePropertyAll(0), // disable default shadow
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(20.0),
                                            child: Image.asset(
                                              "assets/images/17.jpg",
                                              width: 190,
                                              height: 140,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          const Text(
                                            "Trip Memories",
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFFEBF8FF),
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20.0),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.4), // darker shadow
                                        blurRadius: 20, // how soft the shadow is
                                        spreadRadius: 2, // makes shadow a bit larger
                                        offset: const Offset(0, 8), // moves shadow down for floating effect
                                      ),
                                    ],
                                  ),
                                  child: SizedBox(
                                    width: 260,
                                    height: 190,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => Page12()),
                                        );
                                      },
                                      style: ButtonStyle(
                                        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                          RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(20.0),
                                          ),
                                        ),
                                        backgroundColor: const WidgetStatePropertyAll(Color(0xFF4C37B8)),
                                        elevation: const WidgetStatePropertyAll(0), // disable default shadow
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(20.0),
                                            child: Image.asset(
                                              "assets/images/2.jpg",
                                              width: 190,
                                              height: 140,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          const Text(
                                            "Packing List Organizer",
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFFEBF8FF),
                                            ),
                                            textAlign: TextAlign.center,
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
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
