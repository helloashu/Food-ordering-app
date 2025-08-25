import 'package:flutter/material.dart';
import 'order.dart';
import 'cart_item.dart';

class OrderProvider extends ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => List.unmodifiable(_orders);

  Order? get lastOrder => _orders.isNotEmpty ? _orders.first : null;

  void placeOrder(
    List<CartItem> cartItems,
    double totalPrice,
    String address,
    String paymentMethod,
  ) {
    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      items: List<CartItem>.from(cartItems),
      totalPrice: totalPrice,
      dateTime: DateTime.now(),
      address: address,
      paymentMethod: paymentMethod,
    );
    _orders.insert(0, order);
    notifyListeners();
  }
}
