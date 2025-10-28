// screens/product_detail_screen.dart
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/custom_network_image.dart';

class ProductDetailScreen extends StatelessWidget {
  final Map<String, String> product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.white),
        title: Text(product["name"]??"",style: TextStyle(color: AppColors.white),), backgroundColor: AppColors.primaryColor),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CustomNetworkImage(
                  imageUrl: product["img"]!,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(product["name"]!, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text("Category: ${product["cat"]!}", style: const TextStyle(color: AppColors.primaryColor)),
            const SizedBox(height: 8),
            Text(product["price"]!, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Added to cart!",style: TextStyle(color: AppColors.white),)),
                );
              },
              icon: const Icon(Icons.shopping_cart,color: AppColors.white,),
              label: const Text("Add to Cart",style: TextStyle(color: AppColors.white),),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}