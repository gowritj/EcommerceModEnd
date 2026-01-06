import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../data/product_data.dart';
import 'product_details_screen.dart';
import 'wishlist_screen.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  final AppState appState;
  HomeScreen({required this.appState});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      // 🔝 APP BAR WITH SEARCH LOOK
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          height: 40,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(Icons.search, color: Colors.grey),
              SizedBox(width: 8),
              Text('Search...', style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),

      // 🏠 HOME BODY
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Container(
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: NetworkImage(
                    'https://rukminim2.flixcart.com/fk-p-flap/824/586/image/09f4df13a7820d06.jpg?q=90',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                final isFav = widget.appState.wishlist.contains(product);

                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductDetailsScreen(
                        product: product,
                        appState: widget.appState,
                      ),
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            Image.network(product.image, height: 100),
                            Positioned(
                              right: 4,
                              child: IconButton(
                                icon: Icon(
                                  isFav
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: Colors.orange,
                                ),
                                onPressed: () {
                                  setState(() {
                                    widget.appState.toggleWishlist(product);
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                        Text(
                          product.name,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '\$${product.price}',
                          style: TextStyle(color: Colors.orange),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // ⬇️ BOTTOM SHEET NAVIGATION
      bottomSheet: Container(
        height: 65,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 10),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navIcon(Icons.home, 0, () {}),
            _navIcon(Icons.search, 1, () {}),
            _navIcon(Icons.favorite_border, 2, () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      WishlistScreen(appState: widget.appState),
                ),
              );
            }),
            _navIcon(Icons.shopping_cart_outlined, 3, () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CartScreen(appState: widget.appState),
                ),
              );
            }),
            _navIcon(Icons.person_outline, 4, () {}),
          ],
        ),
      ),
    );
  }

  Widget _navIcon(IconData icon, int index, VoidCallback onTap) {
    return IconButton(
      icon: Icon(
        icon,
        color: selectedIndex == index ? Colors.orange : Colors.grey,
      ),
      onPressed: () {
        setState(() => selectedIndex = index);
        onTap();
      },
    );
  }
}
