import 'package:flutter/material.dart';

class cardUi extends StatefulWidget {
  const cardUi({super.key});

  @override
  State<cardUi> createState() => _cardUiState();
}

class _cardUiState extends State<cardUi> {
  final List<String> avatarImages = [
    'web/icons/pic1.jpg',
    'web/icons/pic2.jpg',
    'web/icons/pic3.jpg',
    'web/icons/pic4.jpg',
    'web/icons/pic5.jpg',
  ];

  final List<Map<String, dynamic>> cards = [
    {
      'title': 'React Native learn',
      'subtitle': 'make a landing page and a mobile app',

      'image':
          'https://images.unsplash.com/photo-1515879218367-8466d910aaa4?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8cHJvZ3JhbW1pbmd8ZW58MHx8MHx8fDA%3D',
    },
    {
      'title': 'React js Project',
      'subtitle': 'Medical App implementation and a landing page',

      'image':
          'https://imgs.search.brave.com/fgrD_VXC4yuZ87bOYO1Z9msOruxBYJDNQAas0O0CR64/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly90NC5m/dGNkbi5uZXQvanBn/LzAzLzMxLzAxLzI3/LzM2MF9GXzMzMTAx/MjcyNV9MVFQxeFhE/bEZBbmsxRVJDTW96/TE41TUJGZnpOcE9R/MC5qcGc',
      'progress': '50%',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 10),
        itemCount: cards.length,
        itemBuilder: (context, index) {
          final card = cards[index];
          return Container(
            decoration: BoxDecoration(
              color: Colors.purple.shade200,
              borderRadius: BorderRadius.circular(18),
            ),
            width: 350,
            height: 250,
            margin: EdgeInsets.only(right: 12),
            child: Card(
              color: Colors.transparent,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          card['title'],
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Spacer(),
                        Icon(Icons.menu, color: Colors.white),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                      card['subtitle'],
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                    Spacer(),
                    SizedBox(
                      height: 42,
                      width: 160,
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
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Text("Progress", style: TextStyle(color: Colors.white)),
                        Spacer(),
                        Text("35%", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                    LinearProgressIndicator(
                      borderRadius: BorderRadius.circular(10),
                      value: 0.3,
                      backgroundColor: Colors.white24,
                      color: Colors.white,
                      minHeight: 6,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
