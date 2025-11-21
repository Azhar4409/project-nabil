import 'package:flutter/material.dart';

const greyDark = Color(0xFF212121);
const redColor = Color(0xFFD84315);

class SearchPage extends StatelessWidget {
  final List<Map<String, String>> searchResults = [
    {"title": "Hoodie Urban Wave Oversize","price":"Rp 399.000","image":"https://via.placeholder.com/150"},
    {"title": "Hoodie Street Style","price":"Rp 399.000","image":"https://via.placeholder.com/150"},
    {"title": "Celana Cargo Utility","price":"Rp 489.000","image":"https://via.placeholder.com/150"},
    {"title": "Topi Baseball Edgy","price":"Rp 135.000","image":"https://via.placeholder.com/150"},
    {"title": "Jaket Bomber Street","price":"Rp 699.000","image":"https://via.placeholder.com/150"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("Pencarian"),
        leading: BackButton(),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Cari produk, merek, atau gaya...",
                hintStyle: TextStyle(color: Colors.white54),
                prefixIcon: Icon(Icons.search, color: Colors.white54),
                filled: true,
                fillColor: greyDark,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none),
              ),
            ),
            SizedBox(height: 20),
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Hasil Pencarian Populer",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
            SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: searchResults.length,
                itemBuilder: (_, index) {
                  final product = searchResults[index];
                  return ListTile(
                    leading: Image.network(product["image"]!,
                        width: 60, fit: BoxFit.cover),
                    title: Text(product["title"]!),
                    subtitle: Text(product["price"]!),
                    trailing: Icon(Icons.favorite_border),
                  );
                },
              ),
            ),
            ElevatedButton(
                onPressed: () {},
                child: Text("Muat Lebih Banyak"),
                style: ElevatedButton.styleFrom(backgroundColor: redColor)),
          ],
        ),
      ),
    );
  }
}