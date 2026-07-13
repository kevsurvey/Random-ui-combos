import 'package:flutter/material.dart';
import 'package:one/screens/home.dart';
import 'package:one/screens/profile.dart';

class tasksPage extends StatelessWidget {
  tasksPage({super.key});
  List<String> avatarImages = [
    'web/icons/pic1.jpg',
    'web/icons/pic2.jpg',
    'web/icons/pic3.jpg',
    'web/icons/pic4.jpg',
    'web/icons/pic5.jpg',
  ];

  List<Widget> screens = [homeUI(), Profile()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          padding: EdgeInsets.all(8),
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
        ),
        title: Center(
          child: Text(
            "Daily Tasks",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: CircleAvatar(
              radius: 22,
              backgroundImage: NetworkImage(
                "https://imgs.search.brave.com/w1t7HLhnBd70aNjOUqksx6TmYSxPHufGBOIvxl8HQsQ/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9waWNz/dG90YWxseS5jb20v/d3AtY29udGVudC91/cGxvYWRzLzIwMjUv/MDkvYm9vbmRvY2tz/LXBmcC1odWV5LXJl/dm9sdXRpb25hcnku/d2VicA",
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: Container(
          width: 460,
          // height: 100,
          //  color: Colors.amber,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Text(
                "Create and Check",
                style: TextStyle(fontSize: 30, fontWeight: .bold),
              ),
              Text(
                "You can control the execution of a task by a command in the application",
                style: TextStyle(fontSize: 18),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Icon(Icons.arrow_back_ios),
                  Spacer(),
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(5.0),
                      child: Column(
                        children: [
                          Text("MON", style: TextStyle(fontWeight: .bold)),
                          Spacer(),
                          Text("12"),
                        ],
                      ),
                    ),
                  ),
                  Spacer(),
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(5.0),
                      child: Column(
                        children: [
                          Text("TUE", style: TextStyle(fontWeight: .bold)),
                          Spacer(),
                          Text("13"),
                        ],
                      ),
                    ),
                  ),
                  Spacer(),
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.purple.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(2.0),
                      child: Column(
                        children: [
                          Text(
                            "WED",
                            style: TextStyle(
                              fontWeight: .bold,
                              color: Colors.white,
                            ),
                          ),
                          Spacer(),
                          Divider(color: Colors.grey.shade200, thickness: 2),
                          Spacer(),
                          Text("14", style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                  Spacer(),
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(5.0),
                      child: Column(
                        children: [
                          Text("THUR", style: TextStyle(fontWeight: .bold)),
                          Spacer(),
                          Text("15"),
                        ],
                      ),
                    ),
                  ),
                  Spacer(),
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Column(
                        children: [
                          Text("FRI", style: TextStyle(fontWeight: .bold)),
                          Spacer(),
                          Text("16"),
                        ],
                      ),
                    ),
                  ),
                  Spacer(),
                  Icon(Icons.arrow_forward_ios),
                ],
              ),
              Divider(color: Colors.grey.shade200, thickness: 1, height: 40),
              Row(
                children: [
                  Text(
                    "All Tasks",
                    style: TextStyle(fontWeight: .bold, fontSize: 24),
                  ),
                  Spacer(),
                  Text("See All", style: TextStyle(fontSize: 18)),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    width: 130,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.purple.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        "Total do (2)",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                  Spacer(),
                  Container(
                    width: 130,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        "In progress (2)",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  Spacer(),
                  Container(
                    width: 130,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        "In Review (7)",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Center(
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: AlignmentGeometry.center,
                  children: [
                    Positioned(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: Colors.purple.shade200,
                        ),
                        width: 420,
                        height: 230,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 15,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 250,
                                    child: Text(
                                      "Business consultation with our partners",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 17,
                                      ),
                                    ),
                                  ),
                                  Spacer(),
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.arrow_outward_rounded,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Spacer(),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    "8:00 Am - 9:30 Am",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Spacer(),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 20,
                                horizontal: 20,
                              ),
                              child: Row(
                                children: [
                                  SizedBox(
                                    height: 50,
                                    width: 170,
                                    child: Stack(
                                      children: List.generate(
                                        5,
                                        (avatarIndex) => Positioned(
                                          left: avatarIndex * 28.0,
                                          child: CircleAvatar(
                                            radius: 18,
                                            backgroundImage: AssetImage(
                                              avatarImages[avatarIndex],
                                            ),
                                            backgroundColor: Colors.white,
                                          ),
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
                    Positioned(
                      top: 120,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: Colors.green,
                        ),
                        width: 420,
                        height: 230,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 15,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 250,
                                    child: Text(
                                      "Update the current project   timeline",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 17,
                                      ),
                                    ),
                                  ),
                                  Spacer(),
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.arrow_outward_rounded,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Spacer(),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    "10:00 Am - 10:30 Am",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Spacer(),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 20,
                                horizontal: 20,
                              ),
                              child: Row(
                                children: [
                                  SizedBox(
                                    height: 50,
                                    width: 170,
                                    child: Stack(
                                      children: List.generate(
                                        5,
                                        (avatarIndex) => Positioned(
                                          left: avatarIndex * 28.0,
                                          child: CircleAvatar(
                                            radius: 18,
                                            backgroundImage: AssetImage(
                                              avatarImages[avatarIndex],
                                            ),
                                            backgroundColor: Colors.white,
                                          ),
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
                    Positioned(
                      top: 240,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: Colors.black,
                        ),
                        width: 420,
                        height: 230,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 15,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 250,
                                    child: Text(
                                      "Review and Complete project planning",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 17,
                                      ),
                                    ),
                                  ),
                                  Spacer(),
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.arrow_outward_rounded,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Spacer(),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    "10:00 Am - 10:30 Am",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Spacer(),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 20,
                                horizontal: 20,
                              ),
                              child: Row(
                                children: [
                                  SizedBox(
                                    height: 50,
                                    width: 170,
                                    child: Stack(
                                      children: List.generate(
                                        5,
                                        (avatarIndex) => Positioned(
                                          left: avatarIndex * 28.0,
                                          child: CircleAvatar(
                                            radius: 18,
                                            backgroundImage: AssetImage(
                                              avatarImages[avatarIndex],
                                            ),
                                            backgroundColor: Colors.white,
                                          ),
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
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(10)
          ,
          child: BottomNavigationBar(
            items: [BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.task), label: "Tasks"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile")],
          ),
        ),
      ),
    );
  }
}
