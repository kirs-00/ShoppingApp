import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../newAppRequirements/providers/product_provider.dart';
import '../../newAppRequirements/providers/cart_provider.dart';
import '../../newAppRequirements/providers/theme_provider.dart'; // <- import ThemeProvider
import '../../newAppRequirements/models/product.dart';
import '../../newAppRequirements/screens/product_detail_screen.dart';
import '../../newAppRequirements/screens/cart_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen>
    with SingleTickerProviderStateMixin {
  final categories = [
    "All",
    "smartphones",
    "laptops",
    "fragrances",
    "groceries",
    "skincare"
  ];

  late TabController _tabController;
  bool _isLoading = false;
  List<Product> _products = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: categories.length, vsync: this);
    _loadProducts(categories[0]);

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;
      _loadProducts(categories[_tabController.index]);
    });
  }

  Future<void> _loadProducts(String category) async {
    setState(() => _isLoading = true);
    try {
      final provider = Provider.of<ProductProvider>(context, listen: false);
      final fetched = await provider.fetchProductsByCategory(category);
      setState(() {
        _products = fetched;
      });
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("ShopEasy"),
        actions: [
          // Dark mode toggle button
          IconButton(
            icon: Icon(
              themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: () {
              themeProvider.toggleTheme();
            },
            tooltip: themeProvider.isDarkMode ? "Light Mode" : "Dark Mode",
          ),

          // Cart icon with badge
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
              ),
              if (cart.itemCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.red,
                    child: Text(
                      cart.itemCount.toString(),
                      style:
                          const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: categories.map((c) => Tab(text: c.toUpperCase())).toList(),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _products.isEmpty
              ? const Center(child: Text("No products found"))
              : ListView.builder(
                  itemCount: _products.length,
                  itemBuilder: (ctx, i) => GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ProductDetailScreen(product: _products[i]),
                        ),
                      );
                    },
                    child: Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      child: ListTile(
                        leading: Image.network(_products[i].imageUrl,
                            height: 50, width: 50, fit: BoxFit.cover),
                        title: Text(_products[i].title),
                        subtitle: Text("\$${_products[i].price}"),
                      ),
                    ),
                  ),


                  
                ),


                
    );
  }
}
