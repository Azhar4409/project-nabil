import 'package:flutter/material.dart';

const yellowColor = Color(0xFFFFC107);
const redColor = Color(0xFFD84315);

class AboutUsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Tentang Urban Threads"),
        backgroundColor: Colors.black,
        leading: BackButton(),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text("Jantung Urban Threads",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.white)),
          SizedBox(height: 12),
          Text("Mendefinisikan Ulang Pakaian Jalanan Modern",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          SizedBox(height: 12),
          Text(
            "Urban Threads bukan hanya sebuah merek pakaian; ini adalah sebuah gerakan. Lahir dari semangat eksplorasi, kami berusaha pada cara yang mencerminkan keaslian, kreativitas, dan jiwa yang tak tertandingi dari kehidupan urban. Sejak 2020, kami telah menjadi pelopor dalam membawa estetika pakaian jalanan yang segar dan bernilai kepada dunia.\n\n"
            "Setiap koleksi dirancang untuk individu yang berani yang menolak untuk hambar, individu yang melihat pakaian sebagai bentuk ekspresi diri dan bukan hanya media. Kami menangani kain berkualitas tinggi, desain inovatif, dan komitmen terhadap keberlanjutan.",
            style: TextStyle(color: Colors.white70),
          ),
          SizedBox(height: 16),
          Text("Kualitas Tak Tertandingi, Gaya Tanpa Batas.",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                  fontSize: 16,
                  color: yellowColor)),
          SizedBox(height: 12),
          Text(
            "\"Pakaian Jalanan Bukan Sekadar Pakaian; Itu Adalah Sebuah Sikap, Sebuah Pernyataan, Sebuah Gaya Hidup.\"",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
              fontSize: 16,
              color: redColor,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16),
          Text("- Pendiri Urban Threads",
              style: TextStyle(color: Colors.white70, fontStyle: FontStyle.italic),
              textAlign: TextAlign.right),
          SizedBox(height: 16),
          Text("Nilai Kami",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white)),
          SizedBox(height: 12),
          Text(
            "\"innovasi\": Kami terus mendorong batasan desain, bermain menciptakan hal baru, dan menciptakan tren, bukan mengikuti.\n\n"
            "\"integritas\": Kami berkomitmen pada praktik yang etis dan berkelanjutan, memastikan setiap produk dibuat dengan rasa hormat terhadap manusia dan planet.\n\n"
            "\"komunitas\": Urban Threads adalah tentang membangun jembatan. Kami merayakan individu dan mendukung budaya yang mendorong ekspresi diri.",
            style: TextStyle(color: Colors.white70),
          ),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              // TODO: Aksi jika perlu
              Navigator.of(context).popUntil((route) => route.isFirst); // Kembali home
            },
            style: ElevatedButton.styleFrom(backgroundColor: redColor),
            child: Text("Belanja Sekarang"),
          )
        ],
      ),
    );
  }
}
