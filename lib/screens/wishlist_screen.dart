import 'package:flutter/material.dart';
import '../state/app_state.dart';

class WishlistScreen extends StatelessWidget {
  final AppState appState;
  WishlistScreen({required this.appState});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Wishlist')),
      body: ListView.builder(
        itemCount: appState.wishlist.length,
        itemBuilder: (context, index) {
          final product = appState.wishlist[index];
          return ListTile(
            title: Text(product.name),
            trailing: IconButton(
              icon: Icon(Icons.shopping_cart),
              onPressed: () => appState.addToCart(product),
            ),
          );
        },
      ),
    );
  }
}
