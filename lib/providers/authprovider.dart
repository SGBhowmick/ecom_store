import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  bool _isGuest = true;
  String? _userId;
  bool get isGuest => _isGuest;
  String? get userId => _userId;
  void login(String id) {
    _isGuest = false;
    _userId = id;
    notifyListeners();
  }

  void logout() {
    _isGuest = true;
    _userId = null;
    notifyListeners();
  }
}
