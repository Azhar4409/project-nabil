import 'package:flutter/material.dart';

const yellowColor = Color(0xFFFFC107);
const redColor = Color(0xFFD84315);
const greyDark = Color(0xFF212121);

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Profil"),
        backgroundColor: Colors.black,
        leading: BackButton(),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage('https://via.placeholder.com/120'), // Placeholder for profile picture
            ),
          ),
          SizedBox(height: 16),
          Text(
            "Nabil Satria",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 24,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            "Pengembang Aplikasi Flutter",
            style: TextStyle(
              fontSize: 16,
              color: yellowColor,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: greyDark,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Tentang Saya",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Saya adalah seorang pengembang aplikasi mobile yang passionate tentang teknologi dan desain. Saya suka membuat aplikasi yang user-friendly dan inovatif. Hobiku adalah coding, bermain game, dan eksplorasi dunia teknologi.",
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: greyDark,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Kontak",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.email, color: yellowColor),
                    SizedBox(width: 8),
                    Text(
                      "nabil.satria@gmail.com",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.phone, color: yellowColor),
                    SizedBox(width: 8),
                    Text(
                      "+62 812-3456-7890",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).popUntil((route) => route.isFirst); // Kembali home
            },
            style: ElevatedButton.styleFrom(backgroundColor: redColor),
            child: Text("Kembali ke Beranda"),
          )
        ],
      ),
    );
  }
}
