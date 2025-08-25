import 'cart_item.dart';

class Order {
  final String id;
  final List<CartItem> items;
  final double totalPrice;
  final DateTime dateTime;
  final String address;
  final String paymentMethod;

  Order({
    required this.id,
    required this.items,
    required this.totalPrice,
    required this.dateTime,
    required this.address,
    required this.paymentMethod,
  });
}
