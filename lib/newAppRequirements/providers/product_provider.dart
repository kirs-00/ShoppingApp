import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../newAppRequirements/models/product.dart';

class ProductProvider with ChangeNotifier {
  /// Fetch products by category from DummyJSON API
  Future<List<Product>> fetchProductsByCategory(String category) async {
    final url = Uri.parse("https://dummyjson.com/products/category/$category");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> productsJson = data['products'];
      print(productsJson);
      return productsJson.map((item) => Product.fromJson(item)).toList();
    } else {
      throw Exception("Failed to load $category products");
    }
  }
}
