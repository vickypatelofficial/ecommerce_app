// screens/product_list_screen.dart
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart'; // Import here

class ProductListScreen extends StatelessWidget {
  final String categoryName;

  const ProductListScreen({super.key, required this.categoryName});

  // Mock products (replace with API later)
  List<Map<String, String>> _getProducts(String cat) {
    final allProducts = [
      {
        "name": "Nike Air Max 270",
        "price": "₹8,999",
        "cat": "Shoes",
        "img":
            "https://images.unsplash.com/photo-1542291026-7eec264c27ff?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Adidas Ultraboost",
        "price": "₹12,999",
        "cat": "Shoes",
        "img":
            "https://images.unsplash.com/photo-1600585154340-be6161a56a0c?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Apple Watch Series 8",
        "price": "₹45,900",
        "cat": "Watches",
        "img":
            "https://images.unsplash.com/photo-1546868871-7041f2a55e3c?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Fossil Gen 6",
        "price": "₹22,999",
        "cat": "Watches",
        "img":
            "https://images.unsplash.com/photo-1524805433825-8e9a0b1d3c3b?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Leather Crossbody Bag",
        "price": "₹3,499",
        "cat": "Bags",
        "img":
            "https://images.unsplash.com/photo-1553065342-034a333b1c97?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Tote Bag",
        "price": "₹1,999",
        "cat": "Bags",
        "img":
            "https://images.unsplash.com/photo-1584911846110-2c2a6d9b5a3d?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Sony WH-1000XM5",
        "price": "₹29,999",
        "cat": "Electronics",
        "img":
            "https://images.unsplash.com/photo-1613040809024-b4ef374c1d1d?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "iPhone 15",
        "price": "₹79,900",
        "cat": "Electronics",
        "img":
            "https://images.unsplash.com/photo-1592750477097-64d2d2d2c2e7?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "Denim Jacket",
        "price": "₹2,799",
        "cat": "Clothing",
        "img":
            "https://images.unsplash.com/photo-1552374196-1ab2a1c593e8?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
      {
        "name": "T-Shirt",
        "price": "₹799",
        "cat": "Clothing",
        "img":
            "https://images.unsplash.com/photo-1521572163474-6864f9cf17e6?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
      },
    ];
    return allProducts.where((p) => p["cat"] == cat).toList();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final products = _getProducts(categoryName);

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: AppColors.white,
        ),
        title: Text(
          categoryName,
          style: const TextStyle(color: AppColors.white),
        ),
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
      ),
      body: products.isEmpty
          ? const Center(child: Text("No products found"))
          : Padding(
              padding: EdgeInsets.all(screenWidth * 0.04),
              child: GridView.builder(
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.74,
                  crossAxisSpacing: screenWidth * 0.03,
                  mainAxisSpacing: screenWidth * 0.03,
                ),
                itemBuilder: (context, i) {
                  final p = products[i];

                  return ProductCard(
                    imageUrl: p["img"]!,
                    productName: p["name"]!,
                    price: p["price"]!,
                    categoryName: p["cat"]!,
                    isCartAdded: false,
                    onAddToCartPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("${p["name"]} added to cart!")),
                      );
                    },
                    onProductPressed: () {
                      // Navigate to Product Detail
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailScreen(product: p),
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
