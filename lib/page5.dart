import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mad_project_kk_ra/page4.dart';
import 'package:mad_project_kk_ra/page3.dart';

class Page5 extends StatelessWidget {
  const Page5({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Page5',
      home: const MyHomePage(title: 'Page5'),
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
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Page4()),
                        );
                      },
                      child: Text(
                        'My Trips',
                        style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Color(0xffffffff)),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Container(
                      constraints: BoxConstraints(
                        minHeight: MediaQuery.of(context).size.height,
                      ),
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
                              "Create Trip Plan",
                              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xffffffff)),
                            ),
                            SizedBox(
                              width: 300,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 52.0, bottom: 8.0),
                                child: TextField(
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Color(0xFFffffFF),
                                    label: Text(
                                      "Trip Name",
                                      style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xff002A86), fontSize: 16),
                                    ),
                                    hintText: "Enter trip Name",
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                            ),
                            // Start Date FIELD
                            SizedBox(
                              width: 300,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 13.0, bottom: 8.0),
                                child: TextField(
                                  controller: _startDateController,
                                  readOnly: true,
                                  onTap: _pickStartDate,
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Color(0xFFffffFF),
                                    label: Text(
                                      "Start Date",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xff002A86),
                                        fontSize: 16,
                                      ),
                                    ),
                                    hintText: "Select start date",
                                    border: OutlineInputBorder(),
                                    suffixIcon: IconButton(
                                      icon: Icon(Icons.calendar_today),
                                      onPressed: _pickStartDate,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // END Date FIELD (new)
                            SizedBox(
                              width: 300,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 13.0, bottom: 8.0),
                                child: TextField(
                                  controller: _endDateController,
                                  readOnly: true,
                                  onTap: _pickEndDate,
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Color(0xFFffffFF),
                                    label: Text(
                                      "End Date",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xff002A86),
                                        fontSize: 16,
                                      ),
                                    ),
                                    hintText: "Select end date",
                                    border: OutlineInputBorder(),
                                    suffixIcon: IconButton(
                                      icon: Icon(Icons.calendar_today),
                                      onPressed: _pickEndDate,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 300,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 13.0, bottom: 8.0),
                                child: TextField(
                                  keyboardType: TextInputType.text,
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Color(0xffffffff),
                                    label: Text(
                                      "Members",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xff002A86),
                                        fontSize: 16,
                                      ),
                                    ),
                                    hintText: "Enter username of members",
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 300,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 13.0, bottom: 8.0),
                                child: TextField(
                                  minLines: 5,
                                  maxLines: 10,
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Color(0xFFffffFF),
                                    label: Text(
                                      "Trip Description",
                                      style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xff002A86), fontSize: 16),
                                    ),
                                    hintText: "Tell us about your trip",
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 40, child: Text(" ")),
                            Padding(
                              padding: const EdgeInsets.all(14.0),
                              child: OutlinedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => Page4()),
                                  );
                                },
                                style: OutlinedButton.styleFrom(
                                  minimumSize: Size(100.0, 50.0),
                                  backgroundColor: Color(0xffBDE986),
                                ),
                                child: Text(
                                  "Create",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xff0E2B16),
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
      ),
    );
  }
}
