import 'package:flutter/material.dart';
import 'cart_item.dart';
import 'food_item.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  void addToCart(FoodItem foodItem) {
    final index = _items.indexWhere((item) => item.foodItem.id == foodItem.id);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(foodItem: foodItem));
    }
    notifyListeners();
  }

  void removeFromCart(String foodId) {
    _items.removeWhere((item) => item.foodItem.id == foodId);
    notifyListeners();
  }

  void updateQuantity(String foodId, int quantity) {
    final index = _items.indexWhere((item) => item.foodItem.id == foodId);
    if (index >= 0 && quantity > 0) {
      _items[index].quantity = quantity;
    } else if (index >= 0 && quantity == 0) {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  double get totalPrice => _items.fold(0, (sum, item) => sum + item.totalPrice);

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
