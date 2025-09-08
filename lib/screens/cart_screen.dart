import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final cartItems = cartProvider.cartItems.values.toList();

    return Scaffold(
      appBar: AppBar(title: const Text("My Cart")),
      body: cartItems.isEmpty
          ? const Center(child: Text("Your cart is empty"))
          : ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (ctx, i) {
                final product = cartItems[i];
                return ListTile(
                  leading: Image.network(product.imageUrl, width: 50),
                  title: Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                  subtitle: Text("\$${product.price.toStringAsFixed(2)}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      cartProvider.removeFromCart(product.id);
                    },
                  ),
                );
              },
            ),
      bottomNavigationBar: cartItems.isEmpty
          ? null
          : SafeArea(
              minimum: const EdgeInsets.all(16),
              child: ElevatedButton(
                child: const Text("Checkout (Cash on Delivery)"),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text("Order Placed"),
                      content: const Text("Your order has been placed with Cash on Delivery."),
                      actions: [
                        TextButton(
                          onPressed: () {
                            cartProvider.clearCart();
                            Navigator.of(ctx).pop();
                            Navigator.of(context).pop(); // go back to home
                          },
                          child: const Text("OK"),
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
    );
  }
}
