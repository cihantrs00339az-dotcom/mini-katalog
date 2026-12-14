import 'package:flutter/material.dart';
import 'models/product.dart';
import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';

void main() {
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatefulWidget {
  const MiniKatalogApp({super.key});

  @override
  State<MiniKatalogApp> createState() => _MiniKatalogAppState();
}

class _MiniKatalogAppState extends State<MiniKatalogApp> {
  final List<Product> _cartItems = [];

  void _addToCart(Product product) {
    setState(() {
      _cartItems.add(product);
    });
  }

  void _removeFromCart(int index) {
    setState(() {
      _cartItems.removeAt(index);
    });
  }

  void _clearCart() {
    setState(() {
      _cartItems.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF141414),
        scaffoldBackgroundColor: const Color(0xFFFAFAFA),
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final product = settings.arguments as Product;
          return MaterialPageRoute(
            builder: (_) => ProductDetailScreen(
              product: product,
              onAddToCart: _addToCart,
            ),
          );
        }

        if (settings.name == '/cart') {
          return MaterialPageRoute(
            builder: (_) => CartScreen(
              cartItems: _cartItems,
              onRemoveAt: _removeFromCart,
              onClearCart: _clearCart,
            ),
          );
        }

        return MaterialPageRoute(
          builder: (_) => HomeScreen(
            cartItems: _cartItems,
            onAddToCart: _addToCart,
            onRemoveFromCart: _removeFromCart,
            onClearCart: _clearCart,
          ),
        );
      },
    );
  }
}
