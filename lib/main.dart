import 'package:flutter/material.dart';
import 'package:mad_project_kk_ra/page2.dart';
import 'package:mad_project_kk_ra/page3.dart';
//import 'package:mad_project_kk_ra/page4.dart';
//import 'package:mad_project_kk_ra/page5.dart';
//import 'package:mad_project_kk_ra/page6.dart';
//import 'package:mad_project_kk_ra/page7.dart';
//import 'package:mad_project_kk_ra/page8.dart';
//import 'package:mad_project_kk_ra/page9.dart';
//import 'package:mad_project_kk_ra/page10.dart';
//import 'package:mad_project_kk_ra/page11.dart';
//import 'package:mad_project_kk_ra/page12.dart';
//import 'package:mad_project_kk_ra/page13.dart';
//import 'package:mad_project_kk_ra/page14.dart';
//import 'package:mad_project_kk_ra/page15.dart';
//import 'package:mad_project_kk_ra/page16.dart';
//import 'package:mad_project_kk_ra/page17.dart';
//import 'package:mad_project_kk_ra/page18.dart';
//import 'package:mad_project_kk_ra/page19.dart';


void main() {
  runApp(const MyApp()); //page1
  //runApp(const Page2()); //page2
  //runApp(const Page3()); //page3
  //runApp(const Page4()); //page4
  //runApp(const Page5()); //page5
  //runApp(const Page6()); //page6
  //runApp(const Page7()); //page7
  //runApp(const Page8()); //page8
  //runApp(const Page9()); //page9
  //runApp(const Page10()); //page10
  //runApp(const Page11()); //page11
  //runApp(const Page12()); //page12
  //runApp(const Page13()); //page13
  //runApp(const Page14()); //page14
  //runApp(const Page15()); //page15
  //runApp(const Page16()); //page16
  //runApp(const Page17()); //page17
  //runApp(const Page18()); //page18
  //runApp(const Page19()); //page19

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'page1',
      home: const MyHomePage(title: 'page1'),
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
  final TextEditingController _passwordController = TextEditingController();
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF7858FF),
      //FF7858FF
      appBar: AppBar(
        backgroundColor: Color(0xFFFFB300),
        toolbarHeight: 200,
        title: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Image.asset(
              "assets/images/Picture2.jpg",
              width: 200,
              height: 200,
              fit: BoxFit.cover,
            ),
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
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
                color: Color(0xFF7858FF),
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
                      "Hi!",
                      style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30.0,
                      vertical: 10,
                    ),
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
                            SizedBox(
                              width: 300,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  top: 80.0,
                                  bottom: 13.0,
                                ),
                                child: TextField(
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Color(0xFF89D1FF),
                                    label: Text(
                                      "Username",
                                      style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xff002A86),fontSize: 20,),
                                    ),
                                    hintText: "Enter your username",
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(
                              width: 300,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  top: 13.0,
                                  bottom: 8.0,
                                ),
                                child: TextField(
                                  controller: _passwordController,
                                  obscureText: _obscureText,
                                  decoration: InputDecoration(
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscureText ? Icons.visibility_off : Icons.visibility,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _obscureText = !_obscureText; // Toggles password visibility
                                        });
                                      },
                                    ),
                                    filled: true,
                                    fillColor: Color(0xFF89D1FF),
                                    label: Text(
                                      "Password",
                                      style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xff002A86),fontSize: 20,),
                                    ),
                                    hintText: "Enter your password",
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: OutlinedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => Page3()),
                                  );
                                },
                                style: OutlinedButton.styleFrom(
                                  minimumSize: Size(100.0, 50.0),
                                  backgroundColor: Color(0xffBDE986),
                                ),
                                child: Text(
                                  "Login",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xff0E2B16)
                                  ),
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => Page2()),
                                );                              },
                              child: Text(
                                '(Create New Account)',
                                style: TextStyle(fontSize: 18, color: Color(0xFF450B00), fontWeight: FontWeight.bold),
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
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
