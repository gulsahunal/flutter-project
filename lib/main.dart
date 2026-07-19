import 'package:flutter/material.dart';

import 'data/product_data.dart';
import 'models/product.dart';
import 'pages/cart_page.dart';
import 'pages/home_page.dart';
import 'pages/product_detail_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MiniCatalogApp());
}

class MiniCatalogApp extends StatefulWidget {
  const MiniCatalogApp({super.key});

  @override
  State<MiniCatalogApp> createState() => _MiniCatalogAppState();
}

class _MiniCatalogAppState extends State<MiniCatalogApp> {
  // Sepet uygulamanın ana state'inde tutulur.
  final List<Product> _cartItems = [];

  void _addToCart(Product product) {
    // Ürün sepete eklendiğinde ana state değişir ve sepet rozeti yenilenir.
    setState(() {
      _cartItems.add(product);
    });
  }

  void _openProductDetail(BuildContext context, Product product) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => ProductDetailPage(
          product: product,
          onAddToCart: () => _addToCart(product),
          onOpenCart: () => _openCart(context),
        ),
      ),
    );
  }

  void _openCart(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => CartPage(cartItems: _cartItems),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini Katalog',
      theme: AppTheme.theme,
      home: HomePage(
        products: products,
        cartItemCount: _cartItems.length,
        onProductTap: _openProductDetail,
        onCartTap: (context) => _openCart(context),
      ),
    );
  }
}
