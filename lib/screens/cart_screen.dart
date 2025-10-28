import 'package:ecommerce/widgets/custom_cart_item.dart';
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  var cartItems = [
    CartItemModel(
      id: "1",
      image: "https://images.unsplash.com/photo-1542291026-7eec264c27ff?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80",
      title: "Nike Air Max 270",
      category: "Men's Running Shoes",
      price: 8999.0,
      quantity: 1,
    ),
    CartItemModel(
      id: "2",
      image: "https://images.unsplash.com/photo-1546868871-7041f2a55e3c?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80",
      title: "Apple Watch Series 8",
      category: "Smart Watch",
      price: 45900.0,
      quantity: 1,
    ),
    CartItemModel(
      id: "3",
      image: "https://images.unsplash.com/photo-1553065342-034a333b1c97?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80",
      title: "Leather Crossbody Bag",
      category: "Women's Bag",
      price: 3499.0,
      quantity: 2,
    ),
  ];

  double get subtotal => cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));
  double get delivery => 99.0;
  double get discount => 200.0;
  double get total => subtotal + delivery - discount;

  void updateQuantity(String id, int newQty) {
    setState(() {
      final item = cartItems.firstWhere((e) => e.id == id);
      if (newQty >= 1) item.quantity = newQty;
    });
  }

  void removeItem(String id) {
    setState(() {
      cartItems.removeWhere((e) => e.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isEmpty = cartItems.isEmpty;

    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        automaticallyImplyLeading: false,
        title: const Text('Cart', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
      ),
      body: isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(
                    "https://img.icons8.com/carbon-copy/100/000000/empty-cart.png",
                    height: width * 0.3,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 16),
                  const Text("Your cart is empty!", style: TextStyle(fontSize: 18)),
                ],
              ),
            )
          : Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.only(left: 12, right: 12, top: 12, bottom: 100),
                  child: Column(
                    children: [
                      ...cartItems.map((item) => CartItem(
                            image: item.image,
                            title: item.title,
                            category: item.category,
                            price: (item.price * item.quantity).toStringAsFixed(0),
                            quantity: item.quantity.toString(),
                            onIncrease: () => updateQuantity(item.id, item.quantity + 1),
                            onDecrease: () => updateQuantity(item.id, item.quantity - 1),
                            onRemove: () => removeItem(item.id),
                          )),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: const [
                            BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
                          ],
                        ),
                        child: Column(
                          children: [
                            summaryRow("Sub Total", "Rs.${subtotal.toStringAsFixed(0)}"),
                            summaryRow("Delivery Charges", "Rs.$delivery"),
                            summaryRow("Discount", "- Rs.$discount", color: Colors.red),
                            const Divider(),
                            summaryRow(
                              "Total Price",
                              "Rs.${total.toStringAsFixed(0)}",
                              valueStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.primaryColor),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: CheckoutButton(
                    total: total.toStringAsFixed(0),
                    text: "Continue",
                    onPressed: () {},
                  ),
                ),
              ],
            ),
    );
  }

  Widget summaryRow(String label, String value, {Color? color, TextStyle? valueStyle}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: color ?? Colors.black87)),
          Text(value, style: valueStyle ?? TextStyle(color: color ?? Colors.black87)),
        ],
      ),
    );
  }
}

class CartItemModel {
  final String id;
  final String image;
  final String title;
  final String category;
  final double price;
  int quantity;

  CartItemModel({
    required this.id,
    required this.image,
    required this.title,
    required this.category,
    required this.price,
    required this.quantity,
  });
}

class CheckoutButton extends StatelessWidget {
  final String total;
  final String text;
  final VoidCallback onPressed;

  const CheckoutButton({super.key, required this.total, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, -2))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Total Price', style: TextStyle(color: AppColors.primaryColor, fontSize: 14)),
              Text('Rs. $total', style: const TextStyle(color: AppColors.primaryColor, fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
          ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              minimumSize: Size(width * 0.5, 50),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}