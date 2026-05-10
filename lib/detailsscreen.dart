// lib/detailsscreen.dart

import 'dart:ui';
import 'package:ecom_store/models.dart/bookmodel.dart';
import 'package:ecom_store/providers/cartprovider.dart';
import 'package:ecom_store/providers/wishlistprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BookDetailPage extends StatefulWidget {
  final Book book;

  const BookDetailPage({super.key, required this.book});

  @override
  State<BookDetailPage> createState() => _BookDetailPageState();
}

class _BookDetailPageState extends State<BookDetailPage> {
  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final cartItem = cartProvider.items[widget.book.title];
    final quantityInCart = cartItem?.quantity ?? 0;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.chevron_left, color: Colors.grey[500]),
        ),
        title: Text(
          widget.book.title,
          style: TextStyle(
              color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.more_vert, color: Colors.grey[500]),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Background blurred image
            Stack(
              alignment: Alignment.topCenter,
              children: [
                Container(
                  height: 250,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(widget.book.imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                    child: Container(color: Colors.black.withOpacity(0.1)),
                  ),
                ),
                // Foreground focused book cover
                Container(
                  margin: const EdgeInsets.only(top: 50),
                  height: 300,
                  width: 220,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          spreadRadius: 2,
                          blurRadius: 10),
                    ],
                    image: DecorationImage(
                      image: NetworkImage(widget.book.imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              "by ${widget.book.author}",
              style: TextStyle(color: Colors.black54, fontSize: 16),
            ),
            SizedBox(height: 16),
            // Redesigned Info Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  InfoTile(
                      icon: Icons.star,
                      value: '${widget.book.rating}/5',
                      label: 'Rating'),
                  // 2. Functional Wishlist Button
                  Consumer<WishlistProvider>(
                    builder: (context, wishlistProvider, child) {
                      final isWishlisted =
                          wishlistProvider.isWishlisted(widget.book);
                      return InkWell(
                        onTap: () =>
                            wishlistProvider.toggleWishlist(widget.book),
                        borderRadius: BorderRadius.circular(8),
                        child: InfoTile(
                          icon: isWishlisted
                              ? Icons.favorite
                              : Icons.favorite_border,
                          value: isWishlisted ? 'Saved' : 'Save',
                          label: 'Wishlist',
                          iconColor:
                              isWishlisted ? Colors.redAccent : Colors.brown,
                        ),
                      );
                    },
                  ),
                  // 3. Price Display
                  InfoTile(
                      icon: Icons.sell_outlined,
                      value: '₹${widget.book.price.toStringAsFixed(2)}',
                      label: 'Price'),
                ],
              ),
            ),
            SizedBox(height: 24),
            // Synopsis section
            Text(
              'Synopsis',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Text(
                widget.book.description,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Colors.grey[700], fontSize: 14, height: 1.5),
              ),
            ),
            SizedBox(height: 120), // Space for the bottom bar
          ],
        ),
      ),
      // Persistent Bottom Bar for actions
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(
            16, 12, 16, MediaQuery.of(context).padding.bottom + 12),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                spreadRadius: 2,
                blurRadius: 8),
          ],
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Row(
          children: [
            // 4. Dynamic Quantity Counter
            Expanded(
              child: quantityInCart == 0
                  // Show "Add to Cart" button if not in cart
                  ? ElevatedButton.icon(
                      onPressed: () => cartProvider.addItem(widget.book),
                      icon: Icon(Icons.shopping_cart_outlined),
                      label: Text('Add to Cart'),
                      style: cartButtonStyle(Colors.orange.shade700),
                    )
                  // Show quantity counter if in cart
                  : Container(
                      height: 55,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () => cartProvider.updateQuantity(
                                widget.book.title, -1),
                            icon: Icon(Icons.remove, color: Colors.redAccent),
                          ),
                          Text('$quantityInCart',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          IconButton(
                            onPressed: () => cartProvider.updateQuantity(
                                widget.book.title, 1),
                            icon: Icon(Icons.add, color: Colors.green),
                          ),
                        ],
                      ),
                    ),
            ),
            SizedBox(width: 16),
            // 5. "Buy Now" Button with brown theme
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Implement Buy Now logic (e.g., navigate to checkout)
                },
                child: Text('Buy Now'),
                style: cartButtonStyle(Colors.brown.shade800),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method for consistent button styling
  ButtonStyle cartButtonStyle(Color backgroundColor) {
    return ElevatedButton.styleFrom(
      elevation: 3,
      foregroundColor: Colors.white,
      backgroundColor: backgroundColor,
      fixedSize: Size.fromHeight(55),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    );
  }
}

// A reusable widget for the info tiles (Rating, Wishlist, Price)
class InfoTile extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color iconColor;

  const InfoTile({
    Key? key,
    required this.icon,
    required this.value,
    required this.label,
    this.iconColor = Colors.brown,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: iconColor),
        SizedBox(height: 4),
        Text(value,
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        SizedBox(height: 2),
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
      ],
    );
  }
}
