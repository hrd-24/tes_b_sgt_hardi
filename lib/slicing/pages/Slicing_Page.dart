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
                    backgroundImage: NetworkImage(
                      "https://randomuser.me/api/portraits/men/32.jpg",
                    ),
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
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.settings, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    buildCategoryButton("All Items", Icons.list, true),
                    const SizedBox(width: 8),
                    buildCategoryButton("Dress", Icons.checkroom, false),
                    const SizedBox(width: 8),
                    buildCategoryButton("T-Shirt", Icons.thirty_fps, false),
                    const SizedBox(width: 8),
                    buildCategoryButton("More", Icons.more_horiz, false),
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
                    image:
                        "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c",
                    title: "Modern Light Clothes",
                    category: "T-Shirt",
                    price: 212.99,
                    rating: 5.0,
                  ),
                  ProductCard(
                    image:
                        "https://images.unsplash.com/photo-1503341455253-b2e723bb3dbb",
                    title: "Light Dress Bless",
                    category: "Dress modern",
                    price: 162.99,
                    rating: 5.0,
                  ),
                  ProductCard(
                    image:
                        "https://www.hummel.net/on/demandware.static/-/Sites-hummel-master-catalog/default/dw580bbf91/images/model/215119-9001_A.png",
                    title: "Black Leather Jacket",
                    category: "Jacket",
                    price: 199.99,
                    rating: 5.0,
                  ),
                  ProductCard(
                    image:
                        "https://cdn.pixabay.com/photo/2024/01/20/01/54/ai-generated-8520248_640.jpg",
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
