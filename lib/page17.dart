import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mad_project_kk_ra/page3.dart';
import 'package:mad_project_kk_ra/page14.dart';

class Page17 extends StatelessWidget {
  const Page17({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Page17',
      home: const MyHomePage(title: 'Page17'),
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
  bool isBookmarked = false;
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();

  Future<void> _pickStartDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
      setState(() {
        _startDateController.text = formattedDate;
      });
    }
  }

  Future<void> _pickEndDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
      setState(() {
        _endDateController.text = formattedDate;
      });
    }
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
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Page14()),
                        );
                      },
                      child: Text(
                        'Tour Packages',
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          color: Color(0xffffffff),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Padding(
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
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 50.0,
                                  right: 50,
                                  left: 50,
                                ),
                                child: Text(
                                  "Trip Duration",
                                  style: TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xffffffff),
                                  ),
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 50.0,
                                  right: 50,
                                  left: 50,
                                ),
                                child: Column(
                                  children: [
                                    TextField(
                                      controller: _startDateController,
                                      readOnly: true,
                                      onTap: _pickStartDate,
                                      decoration: InputDecoration(
                                        border: OutlineInputBorder(),
                                        label: Text(
                                          'Start Date',
                                          style: TextStyle(
                                            color: Color(0xff002A86),
                                            fontSize: 16,
                                          ),
                                        ),
                                        hintText: 'Select start date',
                                        suffixIcon: IconButton(
                                          icon: Icon(Icons.calendar_today),
                                          onPressed: _pickStartDate,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 16),
                                    TextField(
                                      controller: _endDateController,
                                      readOnly: true,
                                      onTap: _pickEndDate,
                                      decoration: InputDecoration(
                                        border: OutlineInputBorder(),
                                        label: Text(
                                          'End Date',
                                          style: TextStyle(
                                            color: Color(0xff002A86),
                                            fontSize: 16,
                                          ),
                                        ),
                                        hintText: 'Select end date',
                                        suffixIcon: IconButton(
                                          icon: Icon(Icons.calendar_today),
                                          onPressed: _pickEndDate,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),


                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 30,
                                  bottom: 10.0,
                                ),
                                child: OutlinedButton(
                                  onPressed: () {},
                                  style: OutlinedButton.styleFrom(
                                    minimumSize: Size(100.0, 50.0),
                                    backgroundColor: Color(0xffBDE986),
                                  ),
                                  child: Text(
                                    "Search",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xff0E2B16),
                                    ),
                                  ),
                                ),
                              ),




                              // change when we connect db and connect pages too



                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 20),
                                child: Container(
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.5,
                                        ),
                                        offset: const Offset(5, 5),
                                        blurRadius: 10,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                    color: Color(0xfffff3b8),
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Column(
                                          spacing: 10,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                top: 30,
                                                bottom: 30.0,
                                              ),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.black
                                                          .withValues(
                                                        alpha: 0.5,
                                                      ),
                                                      offset: const Offset(
                                                        5,
                                                        5,
                                                      ),
                                                      blurRadius: 10,
                                                      spreadRadius: 2,
                                                    ),
                                                  ],
                                                  color: Color(0xff0040b0),
                                                  borderRadius:
                                                  BorderRadius.circular(25),
                                                ),
                                                height: 300,
                                                width: 200,

                                                child: Padding(
                                                  padding: const EdgeInsets.all(
                                                    20.0,
                                                  ),
                                                  child: Text(
                                                    textAlign: TextAlign.center,
                                                    "DESCRIPTION HERE",
                                                    style: TextStyle(
                                                      color: Color(0xffffffff),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),

                                        Column(
                                          spacing: 15,
                                          children: [
                                            IconButton(
                                              onPressed: () {
                                                setState(() {
                                                  isBookmarked = !isBookmarked;
                                                });
                                              },
                                              icon: Icon(
                                                isBookmarked
                                                    ? Icons
                                                    .label_important // filled version
                                                    : Icons
                                                    .label_important_outline,
                                                // outlined version
                                                size: 50,
                                                color: Colors.green,
                                              ),
                                            ),

                                            Image.asset(
                                              "assets/images/4.jpg",
                                              width: 150,
                                              height: 150,
                                            ),

                                            Padding(
                                              padding: const EdgeInsets.only(
                                                top: 30,
                                                bottom: 30.0,
                                              ),
                                              child: OutlinedButton(
                                                onPressed: () {},
                                                style: OutlinedButton.styleFrom(
                                                  minimumSize: Size(
                                                    100.0,
                                                    50.0,
                                                  ),
                                                  backgroundColor: Color(
                                                    0xffBDE986,
                                                  ),
                                                ),
                                                child: Text(
                                                  "More",
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.w800,
                                                    color: Color(0xff0E2B16),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 20),
                                child: Container(
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.5,
                                        ),
                                        offset: const Offset(5, 5),
                                        blurRadius: 10,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                    color: Color(0xfffff3b8),
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Column(
                                          spacing: 10,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                top: 30,
                                                bottom: 30.0,
                                              ),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.black
                                                          .withValues(
                                                        alpha: 0.5,
                                                      ),
                                                      offset: const Offset(
                                                        5,
                                                        5,
                                                      ),
                                                      blurRadius: 10,
                                                      spreadRadius: 2,
                                                    ),
                                                  ],
                                                  color: Color(0xff0040b0),
                                                  borderRadius:
                                                  BorderRadius.circular(25),
                                                ),
                                                height: 300,
                                                width: 200,

                                                child: SingleChildScrollView(
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(20.0),
                                                    child: Column(
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.all(
                                                            20.0,
                                                          ),
                                                          child: Text(
                                                            textAlign: TextAlign.center,
                                                            "Thailand",
                                                            style: TextStyle(
                                                              color: Color(0xffffffff),
                                                              fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                                        ),

                                                        Text("About",
                                                          style: TextStyle(color: Color(0xffffffff),),
                                                        ),
                                                        Text("\nThailand invites you on a journey packed with vibrant culture, stunning natural landscapes, and exhilarating activities. Start your adventure by arriving in Bangkok, where TrekPanda representatives will ensure a seamless transition to the lively city of Pattaya, introducing you to the charm of Thailand’s tropical beauty.",
                                                          style: TextStyle(color: Color(0xffffffff),),
                                                        ),
                                                        Text("\nYour journey kicks off with a captivating evening at the famous Alcazar Show, a colorful blend of Thai, Chinese, Indian, Russian, and Persian influences, complete with dazzling costumes and exotic set designs. This is a stunning way to start your holiday.",
                                                          style: TextStyle(color: Color(0xffffffff),),
                                                        ),
                                                        Text("\nPattaya’s Coral Island Tour offers you an idyllic escape. A speedboat takes you across clear waters to Tawaen Beach, where you can stroll along the serene sands or dive into water adventures like snorkeling and sea walking. Discovering the vibrant underwater life here will be an unforgettable experience.",
                                                          style: TextStyle(color: Color(0xffffffff),),
                                                        ),
                                                        Text("\nYour adventure continues in Bangkok, where the city’s cultural heritage unfolds through its iconic temples. A visit to the Golden Buddha Temple and the Temple of the Emerald Buddha will offer you a glimpse into Thailand’s rich spiritual history.",
                                                          style: TextStyle(color: Color(0xffffffff),),
                                                        ),


                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),

                                        Column(
                                          spacing: 15,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(top: 9),
                                              child: IconButton(
                                                onPressed: () {
                                                  setState(() {
                                                    isBookmarked = !isBookmarked;
                                                  });
                                                },
                                                icon: Icon(
                                                  isBookmarked
                                                      ? Icons
                                                      .label_important // filled version
                                                      : Icons
                                                      .label_important_outline,
                                                  // outlined version
                                                  size: 50,
                                                  color: Colors.green,
                                                ),
                                              ),
                                            ),

                                            Image.asset(
                                              "assets/images/4.jpg",
                                              width: 150,
                                              height: 150,
                                            ),

                                            Padding(
                                              padding: const EdgeInsets.only(
                                                top: 30,
                                                bottom: 30.0,
                                              ),
                                              child: OutlinedButton(
                                                onPressed: () {},
                                                style: OutlinedButton.styleFrom(
                                                  minimumSize: Size(
                                                    100.0,
                                                    50.0,
                                                  ),
                                                  backgroundColor: Color(
                                                    0xffBDE986,
                                                  ),
                                                ),
                                                child: Text(
                                                  "More",
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.w800,
                                                    color: Color(0xff0E2B16),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
