import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_theme.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({
    required this.product,
    required this.onAddToCart,
    required this.onOpenCart,
    super.key,
  });

  final Product product;
  final VoidCallback onAddToCart;
  final VoidCallback onOpenCart;

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  bool _isAddedToCart = false;

  void _addProduct() {
    // Ürün ana state'teki sepete eklenir, detay sayfası da kendi görünümünü yeniler.
    widget.onAddToCart();
    setState(() {
      _isAddedToCart = true;
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${widget.product.name} sepete eklendi.'),
          action: SnackBarAction(
            label: 'Sepeti Gör',
            onPressed: widget.onOpenCart,
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      appBar: AppBar(title: const Text('Ürün Detayı')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.pagePadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppTheme.cardRadius),
              child: AspectRatio(
                aspectRatio: 1,
                child: Image.network(
                  product.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const ColoredBox(
                      color: Color(0xFFF1F3F5),
                      child: Center(
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          size: 48,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              product.name,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              '${product.price.toStringAsFixed(2)} ₺',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              product.description,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _isAddedToCart ? widget.onOpenCart : _addProduct,
                icon: Icon(
                  _isAddedToCart
                      ? Icons.shopping_bag_outlined
                      : Icons.add_shopping_cart,
                ),
                label: Text(_isAddedToCart ? 'Sepeti Gör' : 'Sepete Ekle'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
