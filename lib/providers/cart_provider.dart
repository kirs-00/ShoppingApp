import 'package:flutter/material.dart';
import '../models/product.dart';

class CartProvider with ChangeNotifier {
  final Map<int, Product> _cartItems = {};

  Map<int, Product> get cartItems => _cartItems;

  void addToCart(Product product) {
    _cartItems.putIfAbsent(product.id, () => product);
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
}
