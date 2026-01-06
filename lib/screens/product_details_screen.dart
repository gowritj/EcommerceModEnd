import 'package:flutter/material.dart';
import '../models/product.dart';
import '../state/app_state.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Product product;
  final AppState appState;

  ProductDetailsScreen({required this.product, required this.appState});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Products Details'),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite_border),
            onPressed: () => appState.toggleWishlist(product),
          )
        ],
      ),
      body: Column(
        children: [
          Image.network(product.image, height: 220),
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name,
                    style:
                        TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Text('\$${product.price}',
                    style:
                        TextStyle(fontSize: 20, color: Colors.orange)),
                SizedBox(height: 10),
                Text(product.description),
                SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange),
                    onPressed: () => appState.addToCart(product),
                    child: Text('Add to Cart'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
