import 'package:flutter/material.dart';
import 'screens/products_screen.dart';

void main() {
  runApp(const ResortInventoryApp());
}

class ResortInventoryApp extends StatelessWidget {
  const ResortInventoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Resort Inventory Management',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const ProductsScreen(),
    );
  }
}
