import 'package:flutter/material.dart';

class gridCard extends StatefulWidget {
  const gridCard({super.key});

  @override
  State<gridCard> createState() => _gridCardState();
}

class _gridCardState extends State<gridCard> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                width: 200,
                height: 150,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.purple.shade200, Colors.grey.shade200],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 2.0,
                    horizontal: 8.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.notes, color: Colors.black, size: 30),
                      Spacer(),
                      SizedBox(height: 24),
                      Text(
                        'In progress',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                      Spacer(),
                      Text(
                        '12',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: 200,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.task_alt_outlined,
                        color: Colors.black,
                        size: 30,
                      ),
                      Spacer(),
                      Text(
                        'Completed ',
                        style: TextStyle(fontSize: 24, color: Colors.black),
                      ),
                      Spacer(),
                      Text(
                        '25',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                width: 200,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(Icons.timer, color: Colors.black, size: 30),
                      Spacer(),
                      Text(
                        'Overdue',
                        style: TextStyle(fontSize: 24, color: Colors.black),
                      ),
                      Spacer(),
                      Text(
                        '13',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: 200,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.pause_circle_outline_outlined,
                        color: Colors.grey,
                        size: 30,
                      ),
                      Spacer(),
                      Text(
                        'Paused',
                        style: TextStyle(fontSize: 24, color: Colors.black),
                      ),
                      Spacer(),
                      Text(
                        '12',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
