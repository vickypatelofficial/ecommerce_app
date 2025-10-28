import 'package:ecommerce/utils/app_colors.dart';
import 'package:ecommerce/widgets/custom_network_image.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String productName;
  final String categoryName;
  final String price;
  final VoidCallback onAddToCartPressed;
  final VoidCallback onProductPressed;
  final bool? isCartAdded;

  const ProductCard({
    Key? key,
    required this.imageUrl,
    required this.productName,
    required this.categoryName,
    required this.price,
    required this.onAddToCartPressed,
    required this.onProductPressed,
    this.isCartAdded,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Responsive values
    final double screenWidth = MediaQuery.of(context).size.width;
    final double imageHeight = screenWidth * 0.35;
    final double borderRadius = screenWidth * 0.025;
    final double buttonSize = screenWidth * 0.09;
    final double padding = screenWidth * 0.025;

    return InkWell(
      onTap: onProductPressed,
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: borderRadius * 0.8,
              offset: Offset(0, borderRadius * 0.3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Fixed Image
            SizedBox(
              height: imageHeight,
              width: double.infinity,
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(borderRadius)),
                child: CustomNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Text Info
            Expanded(
              child: Padding(
                padding: EdgeInsets.fromLTRB(padding, padding * 0.8, padding, padding * 0.5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        productName,
                        style: TextStyle(
                          color: AppColors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: screenWidth * 0.033,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(height: screenWidth * 0.008),
                    Text(
                      categoryName,
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: screenWidth * 0.028,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),

            // Price + Cart Button (Same Row, Full Tap on Cart)
            Padding(
              padding: EdgeInsets.fromLTRB(padding, 0, padding * 0.6, padding),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Price
                  Flexible(
                    child: Text(
                      price,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: screenWidth * 0.038,
                        color: AppColors.black,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  // Full-Tap Cart Button (Bottom-Right)
                  SizedBox(
                    height: buttonSize,
                    width: buttonSize,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(borderRadius * 0.8),
                          bottomRight: Radius.circular(borderRadius),
                        ),
                        onTap: onAddToCartPressed,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.primaryColor,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(borderRadius * 0.8),
                              bottomRight: Radius.circular(borderRadius),
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            (isCartAdded ?? false) ? Icons.shopping_cart : Icons.add,
                            color: Colors.white,
                            size: buttonSize * 0.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}