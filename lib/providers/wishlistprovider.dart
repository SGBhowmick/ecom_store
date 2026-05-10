import 'dart:convert';
import 'package:ecom_store/providers/authprovider.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models.dart/bookmodel.dart';

// NO CHANGES NEEDED - This provider is well-written.
class WishlistProvider extends ChangeNotifier {
  final AuthProvider? _authProvider;
  List<Book> _wishlist = [];
  WishlistProvider(this._authProvider);
  List<Book> get wishlist => _wishlist;
  String get _wishlistKey {
    if (_authProvider == null || _authProvider!.isGuest) {
      return 'wishlist_guest';
    } else {
      return 'wishlist_${_authProvider!.userId}';
    }
  }

  Future<void> loadWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> wishlistJson = prefs.getStringList(_wishlistKey) ?? [];
    _wishlist = wishlistJson
        .map((jsonString) => Book.fromJson(json.decode(jsonString)))
        .toList();
    notifyListeners();
  }

  Future<void> _saveWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> wishlistJson = _wishlist
        .map((book) => json.encode(book.toJson()))
        .toList();
    await prefs.setStringList(_wishlistKey, wishlistJson);
  }

  bool isWishlisted(Book book) {
    return _wishlist.contains(book);
  }

  void toggleWishlist(Book book) {
    if (isWishlisted(book)) {
      _wishlist.remove(book);
    } else {
      _wishlist.add(book);
    }
    _saveWishlist();
    notifyListeners();
  }
}
