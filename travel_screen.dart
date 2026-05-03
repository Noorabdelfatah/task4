import 'package:flutter/material.dart';

class TravelScreen extends StatelessWidget {
  const TravelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

        Image.network(
        "https://images.unsplash.com/photo-1507525428034-b723cf961d3e",
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
      ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: EdgeInsets.all(20),
              height: 260,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text("Santorini, Greece",
                      style:
                      TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

                  SizedBox(height: 10),

                  Text("Enjoy the beauty of Santorini with amazing views"),

                  Spacer(),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF6C4AB6),
                      minimumSize: Size(double.infinity, 50),
                    ),
                    onPressed: () {},
                    child: Text("Book Now"),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}