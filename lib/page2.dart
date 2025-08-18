import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mad_project_kk_ra/page3.dart';
import 'package:mad_project_kk_ra/main.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'page2',
      home: const MyHomePage(title: 'page2'),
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
      backgroundColor: Color(0xff8D78FF),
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
                child: InkWell(
                  onTap:(){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MyApp()),
                    );
                  } ,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 25), // vertically center the image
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
              // Back button on the left
              Positioned(
                top: 50,
                left: 26,
                child: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MyApp()),
                    );
                  },
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                    size: 40,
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
                borderRadius: BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
                color: Color(0xff8D78FF),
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
                      "CREATE NEW ACCOUNT",
                      style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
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
                                  top: 52.0,
                                  bottom: 8.0,
                                ),
                                child: TextField(
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Color(0xFF89D1FF),
                                    label: Text(
                                      "Username",
                                      style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xff002A86), fontSize: 20),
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
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'))],
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Color(0xFF89D1FF),
                                    label: Text(
                                      "Phone Number",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xff002A86),
                                        fontSize: 20,
                                      ),
                                    ),
                                    hintText: "Enter your phone number",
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
                                  keyboardType: TextInputType.emailAddress,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9@._\-+]')),
                                  ],
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Color(0xFF89D1FF),
                                    label: Text(
                                      "Email id",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xff002A86),
                                        fontSize: 20,
                                      ),
                                    ),
                                    hintText: "Enter your email id",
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

                            SizedBox(
                              height: 40,
                              child: Text(" "), //ADD CODE HERE TO SHOW VALIDATION ERRORS OR MSG
                            ),

                            Padding(
                              padding: const EdgeInsets.all(54.0),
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
                                  "Submit and Login",
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xff0E2B16)
                                  ),
                                ),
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
