import 'package:flutter/material.dart';
import '../../newAppRequirements/models/product.dart';

class CartProvider with ChangeNotifier {
  final Map<int, Product> _cartItems = {};

  Map<int, Product> get cartItems => _cartItems;

  void addToCart(Product product) {
    _cartItems[product.id] = product;
    notifyListeners();
  }

  void removeFromCart(int productId) {
    _cartItems.remove(productId);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  int get itemCount => _cartItems.length;

   double get totalAmount {
    double total = 0.0;
    _cartItems.forEach((key, product) {
      total += product.price;
    });
    return total;
  }

}


