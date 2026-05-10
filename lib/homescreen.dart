// lib/homescreen.dart

import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecom_store/detailsscreen.dart';
import 'package:ecom_store/itemselectedscreen.dart';
import 'package:ecom_store/models.dart/bookmodel.dart';
import 'package:ecom_store/models.dart/categorymodel.dart';
import 'package:ecom_store/uistyles/homescreendesigns.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  final GlobalKey<ScaffoldState>? scaffoldKey;

  Homescreen({super.key, this.scaffoldKey});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  late final List<Book> topPicks;
  late final List<Book> bestSellers;
  late final List<Book> recentlyViewed;

  @override
  void initState() {
    super.initState();

    final sortedBooks = List<Book>.from(allBooks)
      ..sort((a, b) => b.rating.compareTo(a.rating));

    topPicks = sortedBooks.take(5).toList();
    bestSellers = sortedBooks.skip(5).take(10).toList();

    // For "Recently Viewed", we simulate it by shuffling the list.
    // In a real app, you'd track user history.
    recentlyViewed = List<Book>.from(allBooks)..shuffle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderAndCarousel(),
            _buildHorizontalBookList(title: "Best Sellers", books: bestSellers),
            _buildSectionHeader("Genres"),
            _buildGenreList(),
            _buildHorizontalBookList(
                title: "Recently Viewed",
                books: recentlyViewed.take(10).toList()),
            _buildNewsletterCard(),
          ],
        ),
      ),
    );
  }

  /// Builds the top header with the custom painter and the Top Picks carousel.
  Widget _buildHeaderAndCarousel() {
    return Stack(
      children: [
        CustomPaint(
          size: Size(MediaQuery.of(context).size.width, 380),
          painter: HeaderPainter(),
        ),
        Column(
          children: [
            SizedBox(height: 50),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Our Top Picks",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold)),
                  IconButton(
                    icon: Icon(Icons.menu, color: Colors.white, size: 30),
                    onPressed: () =>
                        widget.scaffoldKey?.currentState?.openEndDrawer(),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            CarouselSlider.builder(
              itemCount: topPicks.length,
              itemBuilder: (context, index, realIndex) {
                final book = topPicks[index];
                return _TopPickCard(book: book);
              },
              options: CarouselOptions(
                height: 280,
                enlargeCenterPage: true,
                autoPlay: true,
                autoPlayCurve: Curves.easeInOut,
                viewportFraction: 0.6,
                enlargeFactor: 0.3,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHorizontalBookList(
      {required String title, required List<Book> books}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(title),
        Container(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              return _BookCard(book: book);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildGenreList() {
    return Container(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return _GenreCard(category: category);
        },
      ),
    );
  }

  /// A simple reusable header for each section.
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18.0, 24.0, 18.0, 12.0),
      child: Text(title,
          style: TextStyle(
              color: Colors.black, fontSize: 22, fontWeight: FontWeight.w800)),
    );
  }

  /// The static newsletter subscription card at the bottom.
  Widget _buildNewsletterCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 20),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Monthly Newsletter",
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black)),
          SizedBox(height: 15),
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0)),
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Text(
                      "Receive updates on our stock, new books, and the occasional promotion.",
                      style: TextStyle(color: Colors.grey[600])),
                  SizedBox(height: 20),
                  TextField(
                    controller: _emailController,
                    decoration: inputDecoration("Email Address"),
                  ),
                  SizedBox(height: 10),
                  TextField(
                    controller: _nameController,
                    decoration: inputDecoration("Name"),
                  ),
                  SizedBox(height: 20),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding:
                            EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                        backgroundColor: const Color.fromARGB(255, 162, 73, 25),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {},
                      child: Text("Subscribe"),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  InputDecoration inputDecoration(String hintText) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
      filled: true,
      fillColor: Colors.grey[100],
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      contentPadding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
    );
  }
}

class _TopPickCard extends StatelessWidget {
  final Book book;
  const _TopPickCard({required this.book});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => BookDetailPage(book: book))),
      child: Column(
        children: [
          Expanded(
            child: SizedBox(
              height: 100,
              width: 180,
              child: Card(
                elevation: 8,
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0)),
                child: Image.network(book.imageUrl, fit: BoxFit.cover),
              ),
            ),
          ),
          SizedBox(height: 12),
          Text(book.title,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center),
          Text(book.author,
              style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        ],
      ),
    );
  }
}

class _BookCard extends StatelessWidget {
  final Book book;
  const _BookCard({required this.book});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => BookDetailPage(book: book))),
      child: Container(
        width: 160,
        margin: EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              child: Image.network(book.imageUrl,
                  height: 200, width: double.infinity, fit: BoxFit.cover),
            ),
            SizedBox(height: 8),
            Text(book.title,
                style: TextStyle(fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
            Text(book.author,
                style: TextStyle(color: Colors.grey, fontSize: 12)),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 16),
                SizedBox(width: 4),
                Text(book.rating.toString(),
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _GenreCard extends StatelessWidget {
  final Category category;
  const _GenreCard({required this.category});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => ListScreen(initialGenre: category.title))),
      child: Container(
        width: 300,
        margin: EdgeInsets.symmetric(horizontal: 8),
        child: Card(
          elevation: 4,
          clipBehavior: Clip.antiAlias,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(category.imageUrl, fit: BoxFit.cover),
              Container(color: Colors.black.withOpacity(0.4)), // Dark overlay
              Center(
                child: Text(
                  category.title,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
