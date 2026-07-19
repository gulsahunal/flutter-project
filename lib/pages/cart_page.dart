import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_theme.dart';

class CartPage extends StatelessWidget {
  const CartPage({required this.cartItems, super.key});

  final List<Product> cartItems;

  double get totalPrice {
    // Sepetteki tüm ürün fiyatlarını basitçe toplar.
    return cartItems.fold(0, (total, product) => total + product.price);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sepetim')),
      body: cartItems.isEmpty
          ? const Center(child: Text('Sepetiniz boş'))
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(AppTheme.pagePadding),
                    itemCount: cartItems.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final product = cartItems[index];
                      return Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 4,
                          ),
                          leading: CircleAvatar(
                            backgroundColor:
                                Theme.of(context).colorScheme.primaryContainer,
                            child: const Icon(Icons.shopping_bag_outlined),
                          ),
                          title: Text(product.name),
                          subtitle: Text(product.description),
                          trailing: Text(
                            '${product.price.toStringAsFixed(2)} ₺',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SafeArea(
                  top: false,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppTheme.pagePadding),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border(
                        top: BorderSide(color: Colors.grey.shade200),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Toplam',
                            style: Theme.of(context).textTheme.titleMedium),
                        Text(
                          '${totalPrice.toStringAsFixed(2)} ₺',
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
