import 'package:flutter/material.dart';
import 'package:tes_b_sgt_hardi/slicing/widgets/card.dart';
import 'package:tes_b_sgt_hardi/slicing/widgets/catagory_widgets.dart';

class Slicing extends StatelessWidget {
  const Slicing({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ListView(
            children: [
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Hello, Welcome 👋",
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Albert Stevano",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 22,
                    backgroundImage: AssetImage("assets/images/Profile.png"),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 50,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.search, color: Colors.grey),
                          SizedBox(width: 8),
                          Text(
                            "Search clothes...",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.black, // background hitam
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const ImageIcon(
                      AssetImage('assets/icon/MainIcon.png'),
                      color: Colors.white, // gambar putih
                      size: 24,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    CategoryButton(
                      "All Items",
                      "assets/icon/category.png",
                      false,
                    ),
                    const SizedBox(width: 8),
                    CategoryButton("Dress", "assets/icon/Vector.png", false),
                    const SizedBox(width: 8),
                    CategoryButton("T-Shirt", "assets/icon/tshirt.png", false),
                    const SizedBox(width: 8),
                    CategoryButton("Jeans", "assets/icon/jeans.png", false),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 0.58,
                children: const [
                  ProductCard(
                    image: "assets/images/Product1.png",
                    title: "Modern Light Clothes",
                    category: "T-Shirt",
                    price: 212.99,
                    rating: 5.0,
                  ),
                  ProductCard(
                    image: "assets/images/Product2.png",
                    title: "Light Dress Bless",
                    category: "Dress modern",
                    price: 162.99,
                    rating: 5.0,
                  ),
                  ProductCard(
                    image: "assets/images/Product3.png",
                    title: "Black Leather Jacket",
                    category: "Jacket",
                    price: 199.99,
                    rating: 5.0,
                  ),
                  ProductCard(
                    image: "assets/images/Product4.png",
                    title: "Yellow Wrap Dress",
                    category: "Dress",
                    price: 189.99,
                    rating: 5.0,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
