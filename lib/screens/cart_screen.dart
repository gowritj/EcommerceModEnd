import 'package:flutter/material.dart';
import '../state/app_state.dart';

class CartScreen extends StatefulWidget {
  final AppState appState;
  CartScreen({required this.appState});

  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double discount = 0;

  double get total {
    double sum = widget.appState.cart.fold(0, (a, b) => a + b.price);
    return sum - (sum * discount / 100);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cart')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: widget.appState.cart.length,
              itemBuilder: (context, index) {
                final product = widget.appState.cart[index];
                return ListTile(
                  title: Text(product.name),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      setState(() {
                        widget.appState.removeFromCart(product);
                      });
                    },
                  ),
                );
              },
            ),
          ),
          TextField(
            decoration: InputDecoration(labelText: 'Discount %'),
            keyboardType: TextInputType.number,
            onChanged: (v) =>
                setState(() => discount = double.tryParse(v) ?? 0),
          ),
          Text('Total: \$${total.toStringAsFixed(2)}'),
          ElevatedButton(
            onPressed: () => showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: Text('Order Placed'),
                content: Text('Your order has been placed successfully'),
              ),
            ),
            child: Text('Confirm'),
          )
        ],
      ),
    );
  }
}
