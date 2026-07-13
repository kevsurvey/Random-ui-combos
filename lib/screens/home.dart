import 'package:flutter/material.dart';
import 'package:one/screens/profile.dart';
import 'package:one/screens/tasks.dart';
import 'package:standard_searchbar/standard_searchbar.dart'
    show StandardSearchBar;
import 'package:one/templates/card.dart';
import 'package:one/templates/grids.dart';

class homeUI extends StatefulWidget {
  const homeUI({super.key});

  @override
  State<homeUI> createState() => _homeUIState();
}

class _homeUIState extends State<homeUI> {
  int selectedIndex = 0;
  final List<Widget> screens = [
     homeUI(),
     tasksPage(),
     Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 70,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(5),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://imgs.search.brave.com/w1t7HLhnBd70aNjOUqksx6TmYSxPHufGBOIvxl8HQsQ/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9waWNz/dG90YWxseS5jb20v/d3AtY29udGVudC91/cGxvYWRzLzIwMjUv/MDkvYm9vbmRvY2tz/LXBmcC1odWV5LXJl/dm9sdXRpb25hcnku/d2VicA',
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Welcome Back', style: TextStyle(fontSize: 18)),
            SizedBox(width: 8),
            Text(
              "Alex Morgan!",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications, size: 26),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: StandardSearchBar(
              hintText: 'Search Tasks',
              onChanged: (value) {},
            ),
          ),
          const SizedBox(height: 20),
          cardUi(),
          Padding(
            padding: const EdgeInsetsGeometry.symmetric(
              horizontal: 20,
              vertical: 40,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Monthly Review",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 10),
                Icon(Icons.arrow_drop_down_rounded, size: 34),
              ],
            ),
          ),
          SizedBox(height: 2),
          gridCard(),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BottomNavigationBar(
                currentIndex: selectedIndex,
                onTap: (index) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => screens[index]),
                  );
                },
                backgroundColor: Colors.grey.shade200,
                elevation: 0,
                items: [
                  BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
                  BottomNavigationBarItem(icon: Icon(Icons.task), label: "Tasks"),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.person),
                    label: "Profile",
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
