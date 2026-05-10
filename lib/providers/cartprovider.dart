import 'package:flutter/material.dart';

import '../models.dart/bookmodel.dart';

class CartItem {
  final Book book;
  int quantity;

  CartItem({required this.book, this.quantity = 1});
}

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => {..._items};

  int get itemCount => _items.length;

  double get totalAmount {
    var total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.book.price * cartItem.quantity;
    });
    return total;
  }

  void addItem(Book book) {
    if (_items.containsKey(book.title)) {
      // just increase quantity
      _items.update(
        book.title,
        (existingCartItem) => CartItem(
          book: existingCartItem.book,
          quantity: existingCartItem.quantity + 1,
        ),
      );
    } else {
      // add a new entry
      _items.putIfAbsent(
        book.title,
        () => CartItem(book: book),
      );
    }
    notifyListeners();
  }

  void removeItem(String bookTitle) {
    _items.remove(bookTitle);
    notifyListeners();
  }

  void updateQuantity(String bookTitle, int change) {
    if (!_items.containsKey(bookTitle)) return;

    final currentQuantity = _items[bookTitle]!.quantity;
    if (currentQuantity + change <= 0) {
      // If quantity drops to 0 or less, remove the item
      removeItem(bookTitle);
    } else {
      _items.update(
        bookTitle,
        (existing) =>
            CartItem(book: existing.book, quantity: existing.quantity + change),
      );
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
