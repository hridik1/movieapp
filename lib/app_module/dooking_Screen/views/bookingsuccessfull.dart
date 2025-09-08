import 'package:flutter/material.dart';
import 'package:ticket_widget/ticket_widget.dart';

class BookingSuccessPage extends StatelessWidget {
  const BookingSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Back Button
            Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
            ),

            SizedBox(height: 10),

            // Success Icon
            Icon(Icons.check_circle, color: Colors.green, size: 80),

            SizedBox(height: 12),

            Text(
              "Booking Successful",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              "For Avengers",
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),

            SizedBox(height: 20),

            // 🎟 Ticket Card
            Container(
              margin: EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: TicketWidget(
                width: 350,
                height: 200,
                isCornerRounded: true,
                color: Colors.grey[200]!,
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text("Movie: Avengers: Endgame"),
                    Text("Date: 12th March 2023"),
                    Text("Time: 08:40 AM"),
                    Text("Seat: A1"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
