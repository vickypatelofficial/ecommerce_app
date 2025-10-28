import 'package:ecommerce/screens/product_list_screen.dart';
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/product_card.dart';
import '../widgets/category_card.dart';
import '../widgets/image_carousel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final banners = [
      'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80',
      'https://images.unsplash.com/photo-1607083206869-4c7672e72a8a?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80',
      'https://images.unsplash.com/photo-1441986300917-64672611734d?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80',
    ];

    final categories = [
      {
        "name": "Shoes",
        "img":
            "https://images.unsplash.com/photo-1542291026-7eec264c27ff?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Watches",
        "img":
            "https://images.unsplash.com/photo-1524592094714-0f0654e20314?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Bags",
        "img":
            "https://images.unsplash.com/photo-1553065342-034a333b1c97?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Electronics",
        "img":
            "https://images.unsplash.com/photo-1518770660439-4636190af475?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Clothing",
        "img":
            "https://images.unsplash.com/photo-1551028719-00167b16eac5?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Beauty",
        "img":
            "https://images.unsplash.com/photo-1596462502278-54460b8311b4?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Home",
        "img":
            "https://images.unsplash.com/photo-1586023492125-27b2a57e0ef8?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Sports",
        "img":
            "https://images.unsplash.com/photo-1570549515153-7f7f3c6e3c5d?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Books",
        "img":
            "https://images.unsplash.com/photo-1481627834876-b7833e8f5570?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Toys",
        "img":
            "https://images.unsplash.com/photo-1515486191131-fff9e07e3f41?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
    ];

    final products = [
      {
        "name": "Nike Air Max 270",
        "price": "₹8,999",
        "cat": "Shoes",
        "img":
            "https://images.unsplash.com/photo-1542291026-7eec264c27ff?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Apple Watch Series 8",
        "price": "₹45,900",
        "cat": "Watches",
        "img":
            "https://images.unsplash.com/photo-1546868871-7041f2a55e3c?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Leather Crossbody Bag",
        "price": "₹3,499",
        "cat": "Bags",
        "img":
            "https://images.unsplash.com/photo-1553065342-034a333b1c97?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Sony WH-1000XM5",
        "price": "₹29,999",
        "cat": "Electronics",
        "img":
            "https://images.unsplash.com/photo-1613040809024-b4ef374c1d1d?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Men's Denim Jacket",
        "price": "₹2,799",
        "cat": "Clothing",
        "img":
            "https://images.unsplash.com/photo-1552374196-1ab2a1c593e8?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Mac Lipstick Set",
        "price": "₹4,200",
        "cat": "Beauty",
        "img":
            "https://images.unsplash.com/photo-1587017535342-5f8f8c985d5f?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Minimalist Wall Clock",
        "price": "₹1,299",
        "cat": "Home",
        "img":
            "https://images.unsplash.com/photo-1507473885765-e6ed057f782c?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Premium Yoga Mat",
        "price": "₹1,999",
        "cat": "Sports",
        "img":
            "https://images.unsplash.com/photo-1594736797933-d0501ba2fe65?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Atomic Habits (Hardcover)",
        "price": "₹499",
        "cat": "Books",
        "img":
            "https://images.unsplash.com/photo-1544947950-fa07a98d237f?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "LEGO Star Wars Falcon",
        "price": "₹7,999",
        "cat": "Toys",
        "img":
            "https://images.unsplash.com/photo-1631096264783-cb3a3b3b5e5f?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        title: const Text("E-Commerce App",
            style: TextStyle(color: AppColors.white)),
      ),
      body: ListView(
        padding: EdgeInsets.all(width * 0.04),
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: width * 0.05),
            child: ImageCarousel(imageUrls: banners),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.01),
            child: Text(
              "Categories",
              style: TextStyle(
                  fontSize: width * 0.05, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: width * 0.03),
          SizedBox(
            height: width * 0.35,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, i) {
                final cat = categories[i];
                return Container(
                  width: width * 0.35,
                  margin: EdgeInsets.only(right: width * 0.03),
                  child: CategoryCard(
                    categoryText: cat["name"]!,
                    imageUrl: cat["img"]!,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ProductListScreen(categoryName: cat["name"]!),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
          SizedBox(height: width * 0.06),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.01),
            child: Text(
              "Popular Products",
              style: TextStyle(
                  fontSize: width * 0.05, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: width * 0.03),
          GridView.builder(
            itemCount: products.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.74,
              crossAxisSpacing: width * 0.03,
              mainAxisSpacing: width * 0.03,
            ),
            itemBuilder: (context, i) {
              final p = products[i];
              return ProductCard(
                imageUrl: p["img"]!,
                productName: p["name"]!,
                price: p["price"]!,
                categoryName: p["cat"]!,
                isCartAdded: false,
                onAddToCartPressed: () => print("Added to cart: ${p["name"]}"),
                onProductPressed: () => print("Open product: ${p["name"]}"),
              );
            },
          ),
          SizedBox(height: width * 0.05),
        ],
      ),
    );
  }
}
