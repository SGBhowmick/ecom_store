// lib/profile_page.dart

import 'package:ecom_store/models.dart/bookmodel.dart';
import 'package:ecom_store/personalinfo.dart';
import 'package:ecom_store/providers/authprovider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';

class Review {
  final Book book;
  final String reviewText;
  final int rating; // Rating out of 5

  Review({required this.book, required this.reviewText, required this.rating});
}

// --- Sample Data for Reviews ---
final List<Review> sampleReviews = [
  Review(
    book: allBooks[0], // The Heart of Hell
    reviewText:
        "A must-read for everybody. This book taught me so many things about courage and the sacrifices made.",
    rating: 5,
  ),
  Review(
    book: allBooks[2], // War on the Gothic Line
    reviewText:
        "Incredible storytelling from multiple perspectives. It really puts you in the middle of the conflict. Highly recommended!",
    rating: 4,
  ),
];

// 1. Converted back to a StatefulWidget
class ProfilePage extends StatefulWidget {
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // 2. Restored state management for the app bar
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, auth, child) {
        final purchasedBooks = allBooks.take(5).toList();

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            surfaceTintColor: Colors.transparent,
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: Navigator.canPop(context)
                ? BackButton(color: Colors.grey[700])
                : null,
          ),

          // 4. Using SingleChildScrollView with the controller
          body: SingleChildScrollView(
            controller: _scrollController,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // --- All UI sections are now placed inside this Column ---
                  _buildProfileHeader(auth),
                  const SizedBox(height: 16),
                  _buildStatsAndActions(context),
                  const SizedBox(height: 24),
                  _buildPurchasesSection(context, purchasedBooks),
                  const SizedBox(height: 16),
                  _buildReviewsSection(context, sampleReviews),
                  if (!auth.isGuest) _buildLogoutButton(context, auth),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  /// Builds the top section with user name, description, and avatar.
  Widget _buildProfileHeader(AuthProvider auth) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                auth.isGuest ? "Guest User" : "Will Newman",
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                'Constantly traveling and keeping up to date with business related books.',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        const Expanded(
          flex: 2,
          child: CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(
              "https://img.freepik.com/premium-vector/avatar-profile-icon-flat-style-male-user-profile-vector-illustration-isolated-background-man-profile-sign-business-concept_157943-38764.jpg",
            ),
          ),
        ),
      ],
    );
  }

  /// Builds the row with stats and the "Edit Profile" button.
  Widget _buildStatsAndActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _ProfileStat(count: '21', label: 'Books'),
        _ProfileStat(count: '5', label: 'Reviews'),
        ElevatedButton(
          onPressed: () => Navigator.push(context,
              MaterialPageRoute(builder: (context) => PersonalInfoPage())),
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: const Color.fromARGB(255, 158, 63, 11),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
          child: const Text('Edit Profile'),
        ),
      ],
    );
  }

  /// Builds the horizontal list for "Your Purchases".
  Widget _buildPurchasesSection(BuildContext context, List<Book> books) {
    return Column(
      children: [
        _SectionTitle(title: 'Your Purchases (${books.length})'),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Card(
                  elevation: 6,
                  shadowColor: Colors.black.withOpacity(0.2),
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  child: Image.network(book.imageUrl,
                      width: 130, fit: BoxFit.cover),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  /// Builds the vertical list for "Your Reviews".
  Widget _buildReviewsSection(BuildContext context, List<Review> reviews) {
    return Column(
      children: [
        _SectionTitle(title: 'Your Reviews (${reviews.length})'),
        ...reviews.map((review) => ReviewCard(review: review)).toList(),
      ],
    );
  }

  /// Builds the logout button.
  Widget _buildLogoutButton(BuildContext context, AuthProvider auth) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      child: ElevatedButton.icon(
        onPressed: () {
          auth.logout();
          Navigator.of(context)
              .pushNamedAndRemoveUntil('/dashboard', (route) => false);
        },
        icon: Icon(Icons.logout),
        label: Text("Log Out"),
        style: ElevatedButton.styleFrom(
          minimumSize: Size(double.infinity, 50),
          foregroundColor: Colors.redAccent,
          backgroundColor: Colors.red[50],
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}

// --- Reusable Helper Widgets (Unchanged) ---

class _ProfileStat extends StatelessWidget {
  final String count;
  final String label;
  _ProfileStat({required this.count, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(count,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(color: Colors.grey[600])),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0, bottom: 8.0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Colors.grey[800]),
        ),
      ),
    );
  }
}

class ReviewCard extends StatelessWidget {
  final Review review;
  const ReviewCard({required this.review});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    review.reviewText,
                    style: TextStyle(color: Colors.grey[700]),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 8),
                  Text('Read more >', style: TextStyle(color: Colors.brown)),
                  SizedBox(height: 8),
                  Row(
                    children: List.generate(5, (index) {
                      return Icon(
                        index < review.rating ? Icons.star : Icons.star_border,
                        color: Colors.amber,
                        size: 20,
                      );
                    }),
                  ),
                ],
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              flex: 2,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(review.book.imageUrl,
                    height: 120, fit: BoxFit.cover),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
