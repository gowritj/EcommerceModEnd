import 'package:flutter/material.dart';
import '../models/product.dart';

class AppState extends ChangeNotifier {
  List<Product> wishlist = [];
  List<Product> cart = [];

  void toggleWishlist(Product product) {
    wishlist.contains(product)
        ? wishlist.remove(product)
        : wishlist.add(product);
    notifyListeners();
  }

  void addToCart(Product product) {
    cart.add(product);
    notifyListeners();
  }

  void removeFromCart(Product product) {
    cart.remove(product);
    notifyListeners();
  }
}
