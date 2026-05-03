import 'package:flutter/material.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Color(0xFF6C4AB6),
        elevation: 0,
        title: Text("Shop"),
        actions: [
          Icon(Icons.search),
          SizedBox(width: 10),
          Icon(Icons.notifications_none),
          SizedBox(width: 10),
        ],
      ),

      body: Column(
        children: [

          // 🔥 TOP BANNER (معدل + صورة حقيقية)
          Container(
            margin: EdgeInsets.all(16),
            height: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                image: NetworkImage(
                    "https://images.unsplash.com/photo-1521334884684-d80222895322"
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.black.withOpacity(0.4),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Summer",
                            style: TextStyle(color: Colors.white, fontSize: 20)),
                        Text("Collection",
                            style: TextStyle(color: Colors.white70)),
                        SizedBox(height: 5),
                        Text("50% OFF",
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18)),
                        SizedBox(height: 10),

                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            "Shop Now",
                            style: TextStyle(color: Color(0xFF6C4AB6)),
                          ),
                        )
                      ],
                    ),
                  ),

                  Image.network(
                    "https://cdn-icons-png.flaticon.com/512/3081/3081559.png",
                    height: 80,
                  )
                ],
              ),
            ),
          ),

          // 🛒 Best Seller
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Best Seller",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text("View All",
                    style: TextStyle(color: Color(0xFF6C4AB6))),
              ],
            ),
          ),

          SizedBox(height: 10),

          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: 4,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                List<String> images = [
                  "https://images.unsplash.com/photo-1523275335684-37898b6baf30",
                  "https://images.unsplash.com/photo-1512436991641-6745cdb1723f",
                  "https://images.unsplash.com/photo-1520975958225-5a0c7c7b9c3a",
                  "https://images.unsplash.com/photo-1519741497674-611481863552",
                ];

                return Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFF7F7F7),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [

                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
                          child: Image.network(
                            images[index],
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text("Fashion Item"),
                            Text(
                              "\$120",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}