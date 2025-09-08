import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../models/product.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];

  List<Product> get products => _products;

  Future<void> fetchProducts() async {
    final url = Uri.parse("https://fakestoreapi.com/products");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      _products = data.map((item) => Product.fromJson(item)).toList();
      notifyListeners();
    } else {
      throw Exception("Failed to load products");
    }
  }

  /// 🔹 New method: filter products by category
  List<Product> productsByCategory(String category) {
    if (category == "All") {
      return _products;
    }
    return _products.where((p) => p.category == category).toList();
  }

  /// 🔹 New helper: get all categories dynamically
  List<String> get categories {
    final allCategories = _products.map((p) => p.category).toSet().toList();
    allCategories.insert(0, "All"); // first tab = All
    return allCategories;
  }
}
