import 'package:ecommerce/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'E-Commerce App',
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
