import 'package:flutter/material.dart';
import 'package:movie_app/app_module/dooking_Screen/views/bookingsuccessfull.dart';

class MovieBookingPage extends StatelessWidget {
  final List<String> dates = [
    "12 Fri",
    "13 Sat",
    "14 Sun",
    "15 Mon",
    "16 Thu",
    "17 Fri",
    "18 Sat",
  ];
  final List<String> times = ["08:40 AM", "09:40 AM", "10:40 AM", "11:40 AM"];

  MovieBookingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Image.network(
                    "https://upload.wikimedia.org/wikipedia/en/0/0d/Avengers_Endgame_poster.jpg",
                    height: 300,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 40,
                    left: 10,
                    child: Icon(Icons.arrow_back, color: Colors.white),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      children: [
                        Chip(
                          label: Text("Action"),
                          backgroundColor: Colors.grey[800],
                          labelStyle: TextStyle(color: Colors.white),
                        ),
                        Chip(
                          label: Text("Sci-Fi"),
                          backgroundColor: Colors.grey[800],
                          labelStyle: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Avengers: End Game",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "UA | English | 2 hr 18 min",
                      style: TextStyle(color: Colors.grey[400]),
                    ),
                    SizedBox(height: 16),
                    Text(
                      "After the devastating events of Avengers: Infinity War (2018), "
                      "the universe is in ruins. With the help of remaining allies, "
                      "the Avengers assemble once more in order to reverse Thanos' "
                      "actions and restore balance to the universe.",
                      style: TextStyle(color: Colors.white70),
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Column(
                          children: [
                            CircleAvatar(
                              backgroundImage: NetworkImage(
                                "https://upload.wikimedia.org/wikipedia/commons/2/20/Robert_Downey_Jr_2014_Comic_Con_%28cropped%29.jpg",
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              "Robert\nDowney Jr.",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                        SizedBox(width: 20),
                        Column(
                          children: [
                            CircleAvatar(
                              backgroundImage: NetworkImage(
                                "https://upload.wikimedia.org/wikipedia/commons/1/1e/Scarlett_Johansson_in_Kuwait_01b-tweaked.jpg",
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              "Scarlett\nJohansson",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                height: 70,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: dates.length,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 70,
                      margin: EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                      decoration: BoxDecoration(
                        color: index == 3 ? Colors.red : Colors.grey[900],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        dates[index],
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children:
                      times.map((time) {
                        return Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey[850],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            time,
                            style: TextStyle(color: Colors.white),
                          ),
                        );
                      }).toList(),
                ),
              ),

              SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookingSuccessPage(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: EdgeInsets.symmetric(
                      horizontal: 100,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    "BOOK NOW",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
