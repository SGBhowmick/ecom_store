// lib/orderpage.dart

import 'package:ecom_store/models.dart/bookmodel.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // <-- Import for date formatting

enum OrderStatus { delivered, pending, cancelled }

// --- 1. DATA MODELS REFACTORED TO USE YOUR BOOK MODEL ---

class OrderItem {
  final Book book; // Uses the real Book model
  final int quantity;

  OrderItem({required this.book, required this.quantity});

  double get itemTotal => book.price * quantity;
}

class HistoricalOrder {
  final String id;
  final DateTime date;
  final OrderStatus status;
  final List<OrderItem> items;

  HistoricalOrder({
    required this.id,
    required this.date,
    required this.status,
    required this.items,
  });

  // Calculate total amount dynamically
  double get totalAmount {
    return items.fold(0.0, (sum, item) => sum + item.itemTotal);
  }
}

// --- 2. API SERVICE UPDATED TO GENERATE REALISTIC ORDERS ---

class ApiService {
  static Future<List<HistoricalOrder>> fetchOrderHistory() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Create realistic orders using books from your allBooks list
    return [
      HistoricalOrder(
        id: 'ORD-987654',
        date: DateTime(2023, 10, 25),
        status: OrderStatus.delivered,
        items: [
          OrderItem(book: allBooks[0], quantity: 1), // The Heart of Hell
          OrderItem(book: allBooks[4], quantity: 2), // D-Day
        ],
      ),
      HistoricalOrder(
        id: 'ORD-987611',
        date: DateTime(2023, 11, 15),
        status: OrderStatus.pending,
        items: [
          OrderItem(book: allBooks[7], quantity: 1), // Quantum Echo
          OrderItem(
              book: allBooks[12], quantity: 1), // Whispers of the Deepwood
        ],
      ),
      HistoricalOrder(
        id: 'ORD-987523',
        date: DateTime(2023, 9, 1),
        status: OrderStatus.cancelled,
        items: [
          OrderItem(book: allBooks[16], quantity: 1), // The Alibi Game
        ],
      ),
      HistoricalOrder(
        id: 'ORD-987404',
        date: DateTime(2023, 12, 1),
        status: OrderStatus.delivered,
        items: [
          OrderItem(book: allBooks[20], quantity: 3), // The Mindful Leader
        ],
      ),
    ];
  }
}

// --- 3. UI PAGES REBUILT AND IMPROVED ---

class OrderHistoryPage extends StatefulWidget {
  const OrderHistoryPage({super.key});

  @override
  State<OrderHistoryPage> createState() => _OrderHistoryPageState();
}

class _OrderHistoryPageState extends State<OrderHistoryPage> {
  // State management logic is correct, no changes needed here
  bool _isLoading = true;
  List<HistoricalOrder> _orders = [];
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchOrders();
  }

  Future<void> _fetchOrders() async {
    setState(() => _isLoading = true);
    try {
      final orders = await ApiService.fetchOrderHistory();
      if (mounted) setState(() => _orders = orders);
    } catch (e) {
      if (mounted)
        setState(() => _errorMessage = 'Failed to load order history.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order History'),
        backgroundColor: const Color.fromARGB(255, 158, 63, 11),
        foregroundColor: Colors.white,
      ),
      body: RefreshIndicator(
        onRefresh: _fetchOrders,
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) return const Center(child: CircularProgressIndicator());
    if (_errorMessage.isNotEmpty) return Center(child: Text(_errorMessage));
    if (_orders.isEmpty)
      return const Center(
          child: Text('You have no past orders.',
              style: TextStyle(fontSize: 18, color: Colors.grey)));

    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: _orders.length,
      itemBuilder: (context, index) {
        return _OrderCard(order: _orders[index]);
      },
    );
  }
}

class _OrderCard extends StatelessWidget {
  final HistoricalOrder order;
  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shadowColor: Colors.black.withOpacity(0.1),
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => OrderDetailPage(order: order))),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(order.id,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  _StatusBadge(status: order.status),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Placed on: ${DateFormat.yMMMMd().format(order.date)}', // Correct date format
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // --- UI IMPROVEMENT: Show book cover images ---
                  Row(
                    children: [
                      _buildBookImages(),
                      SizedBox(width: 8),
                      Text('${order.items.length} items',
                          style: TextStyle(color: Colors.grey.shade700)),
                    ],
                  ),
                  Text(
                    '₹${order.totalAmount.toStringAsFixed(2)}', // Use Rupee symbol
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBookImages() {
    // Take up to 3 images to display
    final imagesToShow = order.items.take(3).toList();
    return SizedBox(
      width: 60,
      height: 30,
      child: Stack(
        children: List.generate(imagesToShow.length, (index) {
          return Positioned(
            left: (index * 15).toDouble(),
            child: CircleAvatar(
              radius: 15,
              backgroundImage: NetworkImage(imagesToShow[index].book.imageUrl),
            ),
          );
        }),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  // This widget was well-designed, no changes needed
  final OrderStatus status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    String text = status.name.capitalize();
    Color color;
    switch (status) {
      case OrderStatus.delivered:
        color = Colors.green;
        break;
      case OrderStatus.pending:
        color = Colors.orange;
        break;
      case OrderStatus.cancelled:
        color = Colors.red;
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20)),
      child: Text(text,
          style: TextStyle(color: color, fontWeight: FontWeight.bold)),
    );
  }
}

// --- 4. ORDER DETAIL PAGE COMPLETELY REBUILT ---

class OrderDetailPage extends StatelessWidget {
  final HistoricalOrder order;
  const OrderDetailPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    // Calculate payment details
    final taxRate = 0.05; // 5% tax
    final subtotal = order.totalAmount / (1 + taxRate);
    final taxAmount = order.totalAmount - subtotal;

    return Scaffold(
      appBar: AppBar(
        title: Text('Order: ${order.id}'),
        backgroundColor: const Color.fromARGB(255, 158, 63, 11),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailSection(
              context,
              title: 'Summary',
              children: [
                _buildDetailRow('Order ID', order.id),
                _buildDetailRow(
                    'Order Date', DateFormat.yMMMMd().format(order.date)),
                _buildDetailRow('Status', order.status.name.capitalize()),
              ],
            ),
            const Divider(height: 32),
            _buildDetailSection(
              context,
              title: 'Items Ordered (${order.items.length})',
              children: [
                for (final item in order.items) _OrderItemTile(item: item),
              ],
            ),
            const Divider(height: 32),
            _buildDetailSection(
              context,
              title: 'Payment',
              children: [
                _buildDetailRow('Subtotal', '₹${subtotal.toStringAsFixed(2)}'),
                _buildDetailRow('Tax (5%)', '₹${taxAmount.toStringAsFixed(2)}'),
                const Divider(thickness: 1, height: 16),
                _buildDetailRow(
                    'Total', '₹${order.totalAmount.toStringAsFixed(2)}',
                    isTotal: true),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailSection(BuildContext context,
      {required String title, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey.shade700)),
          Text(
            value,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 18 : 16,
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderItemTile extends StatelessWidget {
  final OrderItem item;
  const _OrderItemTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(item.book.imageUrl,
                width: 60, height: 90, fit: BoxFit.cover),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.book.title,
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text('by ${item.book.author}',
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
                Text('Qty: ${item.quantity}',
                    style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          Text('₹${item.itemTotal.toStringAsFixed(2)}'),
        ],
      ),
    );
  }
}

// Kept your useful String extension
extension StringExtension on String {
  String capitalize() {
    if (this.isEmpty) return "";
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }
}
