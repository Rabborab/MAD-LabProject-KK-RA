import 'package:flutter/material.dart';
import 'package:mad_project_kk_ra/page3.dart';
import 'package:mad_project_kk_ra/page4.dart';

class Page11 extends StatelessWidget {
  const Page11({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Page11',
      home: const MyHomePage(title: 'Page11'),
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
  // Existing sample items (will be shown in the Itinerary List)
  List<Map<String, String>> items = [
    {"number": "1", "name": "item1_Name", "description": "This is item 1 details and description."},
    {"number": "2", "name": "item2_Name", "description": "This is item 2 details and description."},
    {"number": "3", "name": "item3_Name", "description": "This is item 3 details and description."},
    {"number": "4", "name": "item4_Name", "description": "This is item 4 details and description."},
  ];

  // Controls expansion of details per list item
  List<bool> showDetails = [false, false, false, false];

  bool showItineraryList = false;
  bool showTripCalendar = false;

  // Controllers for "Add to Itinerary" inputs
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  // add new item to the itinerary list
  void _addToList() {
    final title = titleController.text.trim();
    final desc = descController.text.trim();
    if (title.isEmpty || desc.isEmpty) return;

    setState(() {
      // Add as a new item at the end
      items.add({
        "number": (items.length + 1).toString(),
        "name": title,
        "description": desc,
      });
      // Maintain showDetails list length
      showDetails.add(false);

      // Ensure the list section is visible so the user sees the added item
      showItineraryList = true;
      showTripCalendar = false;

      // clear inputs
      titleController.clear();
      descController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff8D78FF),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: AppBar(
          backgroundColor: const Color(0xFFFFB300),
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
                  icon: const Icon(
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
          color: const Color(0xFFFFB300),
          child: Padding(
            padding: const EdgeInsets.only(top: 18.0),
            child: Container(
              decoration: const BoxDecoration(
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
                      child: const Text(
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
                        color: const Color(0xff89D1ff),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Center(
                        child: Column(
                          spacing: 20,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 50.0),
                              child: Text(
                                'Itinerary Builder',
                                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xffffffff)),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 20.0,
                                right: 50,
                                left: 50,
                                bottom: 20,
                              ),
                              child: DropdownButtonFormField<String>(
                                decoration: const InputDecoration(
                                  filled: true,
                                  fillColor: Color(0xffffffff),
                                  label: Text(
                                    "Select Trip Name",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xff002A86),
                                      fontSize: 16,
                                    ),
                                  ),
                                  hintText: "Select Trip Name",
                                  border: OutlineInputBorder(),
                                ),
                                items: const [
                                  DropdownMenuItem(value: 'Trip1id', child: Text('Trip1')),
                                  DropdownMenuItem(value: 'Trip2id', child: Text('Trip2')),
                                  DropdownMenuItem(value: 'Trip3id', child: Text('Trip3')),
                                  DropdownMenuItem(value: 'Trip4id', child: Text('Trip4')),
                                ],
                                onChanged: (value) {},
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                SizedBox(
                                  width: 165,
                                  height: 60,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      setState(() {
                                        showItineraryList = true;
                                        showTripCalendar = false;
                                      });
                                    },
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: const Color(0xFF4C37B8),
                                      minimumSize: const Size(160, 50),
                                    ),
                                    child: const Text(
                                      "View Itinerary List",
                                      style: TextStyle(
                                        fontSize: 15,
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
                                      setState(() {
                                        showTripCalendar = true;
                                        showItineraryList = false;
                                      });
                                    },
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: const Color(0xFF4C37B8),
                                      minimumSize: const Size(160, 50),
                                    ),
                                    child: const Text(
                                      "View Trip Calendar",
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Color(0xFFEBF8FF),
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (showItineraryList)
                              Container(
                                width: 370,
                                decoration: BoxDecoration(
                                  color: const Color(0xfffff3b8),
                                  border: Border.all(color: Colors.grey, width: 2.0),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  children: List.generate(items.length, (index) {
                                    final trip = items[index];
                                    return Column(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(top: 15.0, bottom: 10),
                                          child: SizedBox(
                                            width: 200,
                                            height: 40,
                                            child: ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                shape: const StadiumBorder(),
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
                                        ),
                                        if (showDetails[index])
                                          Padding(
                                            padding: const EdgeInsets.only(bottom: 20.0),
                                            child: Container(
                                              width: 300,
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child: Text(trip["description"]!),
                                            ),
                                          ),
                                      ],
                                    );
                                  }),
                                ),
                              ),
                            if (showTripCalendar)
                              Container(
                                width: 370,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xfffff3b8),
                                  border: Border.all(color: Colors.grey, width: 2.0),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Padding(
                                  padding: EdgeInsets.all(30.0),
                                  child: Text("{API here - Cal.com}"),
                                ),
                              ),
                            Padding(
                              padding: const EdgeInsets.all(18.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xfffff3b8),
                                  border: Border.all(color: Colors.grey, width: 2.0),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  spacing: 20,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.only(top: 20, bottom: 18.0),
                                      child: Text(
                                        "Add to Itinerary",
                                        style: TextStyle(
                                          color: Color(0xff002A86),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 300,
                                      child: TextField(
                                        controller: titleController,
                                        keyboardType: TextInputType.text,
                                        decoration: const InputDecoration(
                                          filled: true,
                                          fillColor: Color(0xffffffff),
                                          label: Text(
                                            "Title",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w700,
                                              color: Color(0xff002A86),
                                              fontSize: 16,
                                            ),
                                          ),
                                          hintText: "Enter title",
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 300,
                                      child: TextField(
                                        controller: descController,
                                        minLines: 5,
                                        maxLines: 10,
                                        decoration: const InputDecoration(
                                          filled: true,
                                          fillColor: Color(0xFFffffFF),
                                          label: Text(
                                            "Description",
                                            style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xff002A86), fontSize: 16),
                                          ),
                                          hintText: "Enter description",
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(14.0),
                                          child: OutlinedButton(
                                            onPressed: _addToList,
                                            style: OutlinedButton.styleFrom(
                                              minimumSize: const Size(100.0, 50.0),
                                              backgroundColor: const Color(0xFF4C37B8),
                                            ),
                                            child: const Text(
                                              "Add to List",
                                              style: TextStyle(
                                                fontSize: 16,
                                                color: Color(0xFFffffFF),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(14.0),
                                          child: OutlinedButton(
                                            onPressed: () {
                                              // Keep as placeholder for future calendar add
                                            },
                                            style: OutlinedButton.styleFrom(
                                              minimumSize: const Size(100.0, 50.0),
                                              backgroundColor: const Color(0xFF4C37B8),
                                            ),
                                            child: const Text(
                                              "Add to Calendar",
                                              style: TextStyle(
                                                fontSize: 16,
                                                color: Color(0xFFffffFF),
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
