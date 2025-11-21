import 'package:flutter/material.dart';

const greyDark = Color(0xFF212121);
const yellowColor = Color(0xFFFFC107);
const redColor = Color(0xFFD84315);

class FavoritesPage extends StatelessWidget {
  final List<Map<String, String>> favorites = [
    {"title": "Hoodie Oversized Grunge", "price": "Rp 450.000", "image": "https://via.placeholder.com/150"},
    {"title": "Cargo Pants Urban", "price": "Rp 280.000", "image": "https://via.placeholder.com/150"},
    {"title": "T-Shirt Graffiti", "price": "Rp 110.000", "image": "https://via.placeholder.com/150"},
    {"title": "Sneaker High-Top", "price": "Rp 700.000", "image": "https://via.placeholder.com/150"},
    {"title": "Topi Beanie Hitam", "price": "Rp 90.000", "image": "https://via.placeholder.com/150"},
    {"title": "Jaket Bomber Edgy", "price": "Rp 650.000", "image": "https://via.placeholder.com/150"},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(16),
      itemCount: favorites.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 2 / 3),
      itemBuilder: (_, index) {
        final product = favorites[index];
        return Container(
          decoration: BoxDecoration(
            color: greyDark,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 1,
                    child: Image.network(product["image"]!, fit: BoxFit.cover),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Icon(
                      Icons.favorite,
                      color: redColor,
                      size: 24,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product["title"]!,
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    SizedBox(height: 4),
                    Text(product["price"]!, style: TextStyle(color: yellowColor)),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}