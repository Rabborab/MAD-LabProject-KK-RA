import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
  TextEditingController _passwordController = TextEditingController();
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
                                      style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xff002A86)),
                                    ),
                                    hintText: "Enter Your username",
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
                                      style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xff002A86)),
                                    ),
                                    hintText: "Enter Your Password",
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: OutlinedButton(
                                onPressed: () {},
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
                                // Handle button press
                                print('Borderless button pressed!');
                              },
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
