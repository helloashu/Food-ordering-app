import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_provider.dart';
import '../models/order_provider.dart';
import 'dart:async';

class CartScreen extends StatelessWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: SafeArea(
        child: Container(
          color: Colors.white,
          child: cart.items.isEmpty
              ? const Center(child: Text('Your cart is empty'))
              : ListView.builder(
                  itemCount: cart.items.length,
                  itemBuilder: (context, index) {
                    final item = cart.items[index];
                    return ListTile(
                      leading: Image.network(
                        item.foodItem.imageUrl,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.grey[100],
                          child: const Icon(
                            Icons.fastfood,
                            color: Colors.red,
                            size: 32,
                          ), // or SizedBox.shrink() for nothing
                        ),
                      ),
                      title: Text(item.foodItem.name),
                      subtitle: Text(
                        'Price: \$${item.foodItem.price.toStringAsFixed(2)}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () {
                              if (item.quantity > 1) {
                                cart.updateQuantity(
                                  item.foodItem.id,
                                  item.quantity - 1,
                                );
                              } else {
                                cart.removeFromCart(item.foodItem.id);
                              }
                            },
                          ),
                          Text(item.quantity.toString()),
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () {
                              cart.updateQuantity(
                                item.foodItem.id,
                                item.quantity + 1,
                              );
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () {
                              cart.removeFromCart(item.foodItem.id);
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ),
      bottomNavigationBar: cart.items.isEmpty
          ? null
          : Container(
              color: const Color(0xFFF2EDED),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total: \$${cart.totalPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        final result = await showDialog<Map<String, String>>(
                          context: context,
                          builder: (context) => _CheckoutDialog(),
                        );
                        if (result != null &&
                            result['address'] != null &&
                            result['payment'] != null) {
                          Provider.of<OrderProvider>(
                            context,
                            listen: false,
                          ).placeOrder(
                            cart.items,
                            cart.totalPrice,
                            result['address']!,
                            result['payment']!,
                          );
                          cart.clearCart();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Order placed successfully!'),
                            ),
                          );
                        }
                      },
                      child: const Text('Order'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class _CheckoutDialog extends StatefulWidget {
  @override
  State<_CheckoutDialog> createState() => _CheckoutDialogState();
}

class _CheckoutDialogState extends State<_CheckoutDialog> {
  final _formKey = GlobalKey<FormState>();
  String _address = '';
  String _payment = 'COD';

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Checkout'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              decoration: const InputDecoration(labelText: 'Address'),
              onSaved: (value) => _address = value ?? '',
              validator: (value) =>
                  value == null || value.isEmpty ? 'Enter address' : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _payment,
              items: const [
                DropdownMenuItem(
                  value: 'COD',
                  child: Text('Cash on Delivery (COD)'),
                ),
                DropdownMenuItem(value: 'UPI', child: Text('UPI')),
              ],
              onChanged: (value) => setState(() => _payment = value ?? 'COD'),
              decoration: const InputDecoration(labelText: 'Payment Method'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState?.validate() ?? false) {
              _formKey.currentState?.save();
              Navigator.pop(context, {
                'address': _address,
                'payment': _payment,
              });
            }
          },
          child: const Text('Confirm'),
        ),
      ],
    );
  }
}
