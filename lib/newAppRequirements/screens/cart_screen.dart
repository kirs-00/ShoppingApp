
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../newAppRequirements/providers/cart_provider.dart';
import '../../newAppRequirements/screens/CheckoutScreen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Your Cart")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.cartItems.length,
              itemBuilder: (ctx, i) {
                final product = cart.cartItems.values.toList()[i];
                return ListTile(
                  leading: Image.network(product.imageUrl, width: 50, height: 50),
                  title: Text(product.title),
                  subtitle: Text("\$${product.price}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      cart.removeFromCart(product.id);
                    },
                  ),
                );
              },
            ),
          ),

          // Total + Buy Now button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total: \$${cart.totalAmount.toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ElevatedButton(
                  onPressed: cart.itemCount == 0
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CheckoutScreen(total: cart.totalAmount),
                            ),
                          );
                        },
                  child: const Text("Buy Now"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
