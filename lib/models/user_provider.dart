import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  String? _name;
  String? _email;
  String? _address;
  bool _isLoggedIn = false;

  String? get name => _name;
  String? get email => _email;
  String? get address => _address;
  bool get isLoggedIn => _isLoggedIn;

  void login(String name, String email, String address) {
    _name = name;
    _email = email;
    _address = address;
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _name = null;
    _email = null;
    _address = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  void updateDetails({String? name, String? address}) {
    if (name != null) _name = name;
    if (address != null) _address = address;
    notifyListeners();
  }
}
