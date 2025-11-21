import 'package:flutter/material.dart';
import 'detail_page.dart';
import 'about_us_page.dart';
import 'favorites_page.dart';
import 'search_page.dart';
import 'profile_page.dart';

const yellowColor = Color(0xFFFFC107);
const greyDark = Color(0xFF212121);

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = [
    HomeContentPage(),
    FavoritesPage(),
    AboutUsPage(),
    ProfilePage(),
  ];

  void _onNavTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<String> _pageTitles = ["", "Favorit", "Tentang", "Profil"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.grid_view),
        backgroundColor: Colors.black,
        elevation: 0,
        title: Text(_pageTitles[_selectedIndex]),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              // TODO: Panggil halaman pencarian
            },
          )
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: yellowColor,
        unselectedItemColor: Colors.white70,
        backgroundColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorit'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Tentang'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

class HomeContentPage extends StatelessWidget {
  final List<Map<String, String>> products = [
    {
      "title": "Hoodie Oversize Urban",
      "price": "Rp 299.000",
      "image": "https://via.placeholder.com/150"
    },
    {
      "title": "Kaos Grafis Neon",
      "price": "Rp 175.000",
      "image": "https://via.placeholder.com/150"
    },
    {
      "title": "Celana Cargo Street",
      "price": "Rp 350.000",
      "image": "https://via.placeholder.com/150"
    },
    {
      "title": "Jaket Bomber Retro",
      "price": "Rp 450.000",
      "image": "https://via.placeholder.com/150"
    },
    {
      "title": "Topi Snapback Klasik",
      "price": "Rp 99.000",
      "image": "https://via.placeholder.com/150"
    },
    {
      "title": "Sneakers Edgy",
      "price": "Rp 550.000",
      "image": "https://via.placeholder.com/150"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 16),
      children: [
        SizedBox(height: 16),
        Stack(
          children: [
            Container(
              height: 180,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image:
                      NetworkImage('https://via.placeholder.com/400x180'),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            Container(
              height: 180,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "GAYA JALANAN BARU.",
                    style:
                        TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Temukan koleksi eksklusif yang membedakan Anda.",
                    style: TextStyle(fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: yellowColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: Text("Belanja Sekarang"),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 24),
        Text(
          "PRODUK TERBARU",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        SizedBox(height: 12),
        GridView.builder(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 2 / 3),
          itemBuilder: (_, index) {
            final product = products[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => ProductDetailPage(product: product)),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: greyDark,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: Image.network(product["image"]!, fit: BoxFit.cover),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(product["title"]!,
                              style:
                                  TextStyle(fontWeight: FontWeight.w600)),
                          SizedBox(height: 4),
                          Text(product["price"]!,
                              style: TextStyle(color: yellowColor)),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        )
      ],
    );
  }
}