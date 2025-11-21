import 'package:flutter/material.dart';

const yellowColor = Color(0xFFFFC107);
const redColor = Color(0xFFD84315);

class ProductDetailPage extends StatefulWidget {
  final Map<String, String> product;
  ProductDetailPage({required this.product});

  @override
  _ProductDetailPageState createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  String selectedSize = "M";
  String selectedColor = "black";

  Widget colorOption(Color color, String colorName) {
    bool selected = selectedColor == colorName;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedColor = colorName;
        });
      },
      child: Container(
        margin: EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: selected ? Border.all(color: yellowColor, width: 2) : null,
        ),
        child: CircleAvatar(
          backgroundColor: color,
          radius: 16,
          child: selected ? Icon(Icons.check, color: Colors.white) : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Produk"),
        backgroundColor: Colors.black,
        leading: BackButton(),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite_border),
            onPressed: () {},
          )
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: ElevatedButton.icon(
          icon: Icon(Icons.shopping_cart),
          label: Text("Tambah ke Keranjang"),
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 48),
            backgroundColor: redColor,
          ),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Image.network(
            product["image"]!,
            height: 250,
            fit: BoxFit.cover,
          ),
          SizedBox(height: 16),
          Text(
            product["title"] ?? '',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
          ),
          SizedBox(height: 8),
          Text(
            "Rp 899.000",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: redColor,
            ),
          ),
          SizedBox(height: 12),
          Text(
            "Terbuat dari bahan anti air premium, jaket parka ini adalah teman sempurna untuk petualangan urban Anda. "
            "Desain modern dengan banyak saku dan penyesuaian untuk kenyamanan maksimal. Tampil berani dengan gaya jalanan sejati.",
            style: TextStyle(fontSize: 14),
          ),
          SizedBox(height: 16),
          Text("Ukuran", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Row(
              children: ["S", "M", "L", "XL"].map((size) {
            bool selected = selectedSize == size;
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedSize = size;
                });
              },
              child: Container(
                margin: EdgeInsets.only(right: 8),
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                decoration: BoxDecoration(
                  border: Border.all(
                      color: selected ? yellowColor : Colors.white30),
                  borderRadius: BorderRadius.circular(6),
                  color: selected ? yellowColor.withValues(alpha: 0.2) : null,
                ),
                child: Text(
                  size,
                  style: TextStyle(
                      fontWeight: selected ? FontWeight.bold : null,
                      color: selected ? yellowColor : Colors.white),
                ),
              ),
            );
          }).toList()),
          SizedBox(height: 16),
          Text("Warna", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Row(
            children: [
              colorOption(Colors.black, "black"),
              colorOption(Colors.red, "red"),
              colorOption(Colors.green, "green"),
            ],
          ),
        ],
      ),
    );
  }
}