import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_theme.dart';
import '../widgets/product_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    required this.products,
    required this.cartItemCount,
    required this.onProductTap,
    required this.onCartTap,
    super.key,
  });

  final List<Product> products;
  final int cartItemCount;
  final void Function(BuildContext context, Product product) onProductTap;
  final ValueChanged<BuildContext> onCartTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Katalog'),
        actions: [
          IconButton(
            onPressed: () => onCartTap(context),
            tooltip: 'Sepeti aç',
            icon: Badge(
              isLabelVisible: cartItemCount > 0,
              label: Text('$cartItemCount'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppTheme.pagePadding),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return ProductCard(
              product: product,
              onTap: () => onProductTap(context, product),
            );
          },
        ),
      ),
    );
  }
}
