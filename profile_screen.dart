import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF6C4AB6),

      body: Column(
        children: [

          // 🔥 Header منحني
          Container(
            padding: EdgeInsets.only(top: 60, bottom: 30),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(0xFF6C4AB6),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(40),
              ),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundImage: NetworkImage(
                    "https://cdn.pixabay.com/photo/2022/07/09/17/43/female-7309755_1280.png",
                  ),
                ),
                SizedBox(height: 10),
                Text("nooreleyoun ",
                    style: TextStyle(color: Colors.white, fontSize: 18)),
                Text("Flutter Developer",
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          SizedBox(height: 20),

          // 📊 Stats
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              stat("120", "Posts"),
              stat("2.5K", "Followers"),
              stat("320", "Following"),
            ],
          ),

          SizedBox(height: 20),

          // 📋 List
          Expanded(
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: ListView(
                children: [
                  item("Personal Information"),
                  item("My Posts"),
                  item("Saved Items"),
                  item("Settings"),
                  item("Log Out"),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget stat(String num, String label) {
    return Column(
      children: [
        Text(num, style: TextStyle(fontWeight: FontWeight.bold)),
        Text(label),
      ],
    );
  }

  Widget item(String text) {
    return ListTile(
      title: Text(text),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
    );
  }
}