///App 1

import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import './providers/product_provider.dart';
// import './providers/cart_provider.dart';
// import './screens/product_list_screen.dart';

// void main() {
//   runApp(const ShopEasy());
// }

// class ShopEasy extends StatelessWidget {
//   const ShopEasy({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (_) => ProductProvider()),
//         ChangeNotifierProvider(create: (_) => CartProvider()),
//       ],
//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
//         title: 'ShopEasy',
//         theme: ThemeData(primarySwatch: Colors.blue),
//         home: const ProductListScreen(),
//       ),
//     );
//   }
// }


///////App tow newAppRequirement
///
///import 'package:flutter/material.dart';
///
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_easy/newAppRequirements/providers/theme_provider.dart';
import './newAppRequirements/providers/product_provider.dart';
import './newAppRequirements/providers/cart_provider.dart';
import './newAppRequirements/screens/product_list_screens.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
   ChangeNotifierProvider(create: (_) => CartProvider()),
    ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
      final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ShopEasy',
      
      // Theme configuration
     theme: ThemeData(
      brightness: Brightness.light,
      primarySwatch: Colors.blue,
    ),
    darkTheme: ThemeData(
      brightness: Brightness.dark,
      primarySwatch: Colors.blue,
    ),
    themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
    
      home: const ProductListScreen(),
    );
  }
}