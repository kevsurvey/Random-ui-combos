import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Settings",
          style: TextStyle(fontSize: 26, fontWeight: .bold),
        ),
      ),
      body: Column(
        children: [
          Center(
            child: Column(
              children: [
                Container(
                  width: 400,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: CircleAvatar(
                          radius: 30,
                          backgroundImage: NetworkImage(
                            "https://imgs.search.brave.com/w1t7HLhnBd70aNjOUqksx6TmYSxPHufGBOIvxl8HQsQ/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9waWNz/dG90YWxseS5jb20v/d3AtY29udGVudC91/cGxvYWRzLzIwMjUv/MDkvYm9vbmRvY2tz/LXBmcC1odWV5LXJl/dm9sdXRpb25hcnku/d2VicA",
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 10,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Alex Morgan",
                              style: TextStyle(fontSize: 24, fontWeight: .bold),
                            ),
                            SizedBox(height: 7),
                            Text("FullStack Developer & DevOps Engineer"),
                          ],
                        ),
                      ),
                      Spacer(),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.arrow_forward_ios),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  width: 400,
                  height: 40,
                  child: Text(
                    "Other settings",
                    style: TextStyle(fontSize: 24, fontWeight: .bold),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  width: 400,
                  height: 290,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Icon(Icons.person_3_outlined),
                            SizedBox(width: 10),
                            Text(
                              "Profile details",
                              style: TextStyle(fontSize: 17),
                            ),
                            Spacer(),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.arrow_forward_ios),
                            ),
                          ],
                        ),
                        Spacer(),
                        Divider(color: Colors.grey.shade100, thickness: 2),
                        Spacer(),
                        Row(
                          children: [
                            Icon(Icons.security_rounded),
                            SizedBox(width: 10),
                            Text("Password", style: TextStyle(fontSize: 17)),
                            Spacer(),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.arrow_forward_ios),
                            ),
                          ],
                        ),
                        Spacer(),
                        Divider(color: Colors.grey.shade100, thickness: 2),
                        Spacer(),
                        Row(
                          children: [
                            Icon(Icons.notifications_none_outlined),
                            SizedBox(width: 10),
                            Text(
                              "Notifications",
                              style: TextStyle(fontSize: 17),
                            ),
                            Spacer(),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.arrow_forward_ios),
                            ),
                          ],
                        ),
                        Spacer(),
                        Divider(color: Colors.grey.shade100, thickness: 2),
                        Spacer(),
                        Row(
                          children: [
                            Icon(Icons.dark_mode_outlined),
                            SizedBox(width: 10),
                            Text("Dark mode", style: TextStyle(fontSize: 17)),
                            Spacer(),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.toggle_off, size: 32),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  width: 400,
                  height: 290,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Icon(Icons.support_agent_outlined),
                            SizedBox(width: 10),
                            Text("Support", style: TextStyle(fontSize: 17)),
                            Spacer(),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.arrow_forward_ios),
                            ),
                          ],
                        ),
                        Spacer(),
                        Divider(color: Colors.grey.shade100, thickness: 2),
                        Spacer(),
                        Row(
                          children: [
                            Icon(Icons.error_outline_rounded),
                            SizedBox(width: 10),
                            Text(
                              "Report an issue",
                              style: TextStyle(fontSize: 17),
                            ),
                            Spacer(),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.arrow_forward_ios),
                            ),
                          ],
                        ),
                        Spacer(),
                        Divider(color: Colors.grey.shade100, thickness: 2),
                        Spacer(),
                        Row(
                          children: [
                            Icon(Icons.help_outline_outlined),
                            SizedBox(width: 10),
                            Text(
                              "About character AI",
                              style: TextStyle(fontSize: 17),
                            ),
                            Spacer(),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.arrow_forward_ios),
                            ),
                          ],
                        ),
                        Spacer(),
                        Divider(color: Colors.grey.shade100, thickness: 2),
                        Spacer(),
                        Row(
                          children: [
                            Icon(Icons.language_rounded),
                            SizedBox(width: 10),
                            Text("Language", style: TextStyle(fontSize: 17)),
                            Spacer(),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.arrow_forward_ios),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  width: 400,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.power_settings_new),
                      ),
                      SizedBox(width: 10,),
                      Text("Log Out", style: TextStyle(fontSize: 17))
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
