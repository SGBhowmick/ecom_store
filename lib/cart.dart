// lib/cart.dart

import 'package:ecom_store/providers/cartprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatefulWidget {
  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        final cartItems = cart.items.values.toList();

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: Text('Cart (${cart.itemCount})'),
            surfaceTintColor: Colors.white,
            centerTitle: true,
            backgroundColor: Colors.white,
            elevation: 0,
            automaticallyImplyLeading: false,
          ),
          body: SafeArea(
            child: Column(
              children: [
                if (cartItems.isEmpty)
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.shopping_cart_outlined,
                              size: 80, color: Colors.grey[300]),
                          SizedBox(height: 16),
                          Text("Your Cart is Empty",
                              style:
                                  TextStyle(fontSize: 20, color: Colors.grey)),
                        ],
                      ),
                    ),
                  )
                // If the cart has items, show the list.
                else
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      itemCount: cartItems.length,
                      itemBuilder: (context, index) {
                        final item = cartItems[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Dismissible(
                            key: ValueKey(item.book.title),
                            direction: DismissDirection.endToStart,
                            onDismissed: (direction) {
                              cart.removeItem(item.book.title);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(
                                        '${item.book.title} removed from cart')),
                              );
                            },
                            background: Container(
                              decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(16.0)),
                              alignment: Alignment.centerRight,
                              padding: EdgeInsets.symmetric(horizontal: 20.0),
                              child: Icon(Icons.delete, color: Colors.white),
                            ),
                            child: CartItemCard(
                              cartItem: item,
                              onQuantityChanged: (change) =>
                                  cart.updateQuantity(item.book.title, change),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                // The bottom sheet, now safely inside the SafeArea.
                if (cartItems.isNotEmpty)
                  CartBottomSheet(totalAmount: cart.totalAmount),
              ],
            ),
          ),
        );
      },
    );
  }
}

// No changes are needed for the widgets below. They are already correct.

class CartItemCard extends StatelessWidget {
  final CartItem cartItem;
  final Function(int) onQuantityChanged;

  CartItemCard({
    required this.cartItem,
    required this.onQuantityChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(color: Colors.black12, spreadRadius: 1, blurRadius: 5)
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.network(
              cartItem.book.imageUrl,
              width: 70,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 16.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(cartItem.book.title,
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 4),
                Text('₹${cartItem.book.price.toStringAsFixed(2)}',
                    style: TextStyle(color: Colors.grey[600])),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                  icon: Icon(Icons.remove_circle_outline,
                      color: Colors.grey[600]),
                  onPressed: () => onQuantityChanged(-1)),
              Text('${cartItem.quantity}',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              IconButton(
                  icon: Icon(Icons.add_circle_outline, color: Colors.grey[600]),
                  onPressed: () => onQuantityChanged(1)),
            ],
          ),
        ],
      ),
    );
  }
}

class CartBottomSheet extends StatelessWidget {
  final double totalAmount;
  const CartBottomSheet({required this.totalAmount});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 239, 224, 213),
        borderRadius: BorderRadius.vertical(top: Radius.circular(26.0)),
        boxShadow: [
          BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 7)
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Total:',
                    style: TextStyle(fontSize: 16, color: Colors.brown[700])),
                Text(
                  '₹${totalAmount.toStringAsFixed(2)}',
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown[900]),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) =>
                    CheckoutBottomSheet(totalAmount: totalAmount),
              );
            },
            child: Text('Checkout',
                style: TextStyle(color: Colors.white, fontSize: 18)),
            style: ElevatedButton.styleFrom(
              elevation: 10,
              backgroundColor: Colors.brown[800],
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0)),
              padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 40),
            ),
          ),
        ],
      ),
    );
  }
}

class CheckoutBottomSheet extends StatelessWidget {
  final double totalAmount;
  CheckoutBottomSheet({required this.totalAmount});

  @override
  Widget build(BuildContext context) {
    return Container(
      // Add padding to respect the bottom safe area from within the modal sheet
      padding: EdgeInsets.fromLTRB(
          24.0, 24.0, 24.0, MediaQuery.of(context).viewInsets.bottom + 24.0),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total Amount',
                  style: TextStyle(color: Colors.white, fontSize: 18)),
              Text('₹${totalAmount.toStringAsFixed(2)}',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: 24.0),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.brown[600],
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0)),
              padding: EdgeInsets.symmetric(vertical: 16.0),
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Center(
              child: Text('CONFIRM PAYMENT',
                  style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }
}
