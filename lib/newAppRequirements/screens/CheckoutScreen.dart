import 'package:flutter/material.dart';

class CheckoutScreen extends StatelessWidget {
  final double total;

  const CheckoutScreen({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Checkout")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Order Summary",
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),
            Text("Total Amount: \$${total.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 30),

            Text("Payment Method",
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),

            ListTile(
              leading: const Icon(Icons.money),
              title: const Text("Cash on Delivery"),
              trailing: const Icon(Icons.check_circle, color: Colors.green),
            ),

            const Spacer(),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text("Order Placed"),
                      content: const Text(
                          "Your order has been placed successfully with Cash on Delivery."),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(ctx); // close dialog
                            Navigator.pop(context); // back to cart
                            Navigator.pop(context); // back to products
                          },
                          child: const Text("OK"),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text("Confirm Order"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
