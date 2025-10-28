// screens/category_screen.dart
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/category_card.dart';
import 'product_list_screen.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  // ─── 10 Real Categories with working images ───
  final List<Map<String, String>> categories = const [
    {
      "name": "Shoes",
      "img": "https://images.unsplash.com/photo-1542291026-7eec264c27ff?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
    },
    {
      "name": "Watches",
      "img": "https://images.unsplash.com/photo-1524592094714-0f0654e20314?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
    },
    {
      "name": "Bags",
      "img": "https://images.unsplash.com/photo-1553065342-034a333b1c97?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
    },
    {
      "name": "Electronics",
      "img": "https://images.unsplash.com/photo-1518770660439-4636190af475?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
    },
    {
      "name": "Clothing",
      "img": "https://images.unsplash.com/photo-1551028719-00167b16eac5?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
    },
    {
      "name": "Beauty",
      "img": "https://images.unsplash.com/photo-1596462502278-54460b8311b4?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
    },
    {
      "name": "Home",
      "img": "https://images.unsplash.com/photo-1586023492125-27b2a57e0ef8?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
    },
    {
      "name": "Sports",
      "img": "https://images.unsplash.com/photo-1570549515153-7f7f3c6e3c5d?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
    },
    {
      "name": "Books",
      "img": "https://images.unsplash.com/photo-1481627834876-b7833e8f5570?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
    },
    {
      "name": "Toys",
      "img": "https://images.unsplash.com/photo-1515486191131-fff9e07e3f41?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
         automaticallyImplyLeading: false,
          iconTheme: const IconThemeData(color: AppColors.white),
        title: const Text("All Categories",style: TextStyle(color: AppColors.white),),
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(screenWidth * 0.04),
        child: GridView.builder(
          itemCount: categories.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.1,
            crossAxisSpacing: screenWidth * 0.04,
            mainAxisSpacing: screenWidth * 0.04,
          ),
          itemBuilder: (context, index) {
            final cat = categories[index];
            return CategoryCard(
              categoryText: cat["name"]!,
              imageUrl: cat["img"]!,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductListScreen(categoryName: cat["name"]!),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}