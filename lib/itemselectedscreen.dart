// lib/list_screen.dart

import 'package:ecom_store/detailsscreen.dart';
import 'package:ecom_store/models.dart/bookmodel.dart';
import 'package:ecom_store/providers/wishlistprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecom_store/providers/cartprovider.dart';

class ListScreen extends StatefulWidget {
  final String? initialGenre;
  const ListScreen({Key? key, this.initialGenre}) : super(key: key);

  @override
  _ListScreenState createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  TextEditingController _searchController = TextEditingController();
  List<Book> _booksForCurrentView = [];
  List<Book> displayedBooks = [];

  String sortBy = 'Featured Titles';
  String genre = 'Biography';
  int rating = 5;

  @override
  void initState() {
    super.initState();
    // This logic correctly filters books by genre if one is passed to the screen
    if (widget.initialGenre != null) {
      _booksForCurrentView = allBooks
          .where((book) =>
              book.genre.toLowerCase() == widget.initialGenre!.toLowerCase())
          .toList();
    } else {
      _booksForCurrentView = allBooks;
    }
    displayedBooks = _booksForCurrentView;
    _searchController.addListener(_filterBooks);
  }

  // All your state management methods (_filterBooks, _clearSearch, etc.) are correct.
  // No changes needed here.
  void _filterBooks() {
    setState(() {
      displayedBooks = _booksForCurrentView
          .where((book) =>
              book.title
                  .toLowerCase()
                  .contains(_searchController.text.toLowerCase()) ||
              book.author
                  .toLowerCase()
                  .contains(_searchController.text.toLowerCase()))
          .toList();
    });
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      displayedBooks = _booksForCurrentView;
    });
  }

  void _showFilterBottomSheet() async {
    final filters = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true, // Recommended for better layout
      builder: (context) {
        return FilterPage(
          initialSortBy: sortBy,
          initialGenre: genre,
          initialRating: rating,
        );
      },
    );

    if (filters != null) {
      setState(() {
        sortBy = filters['sortBy'];
        genre = filters['genre'];
        rating = filters['rating'];
        _applyFilters();
      });
    }
  }

  void _applyFilters() {
    setState(() {
      displayedBooks = allBooks.where((book) {
        bool matchesSortBy = (sortBy == 'Featured Titles');
        bool matchesGenre = book.title.contains(genre);
        bool matchesRating = book.rating >= rating;
        return matchesSortBy && matchesGenre && matchesRating;
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.transparent,
            pinned: true, // The search bar stays at the top
            title: Container(
              height: 48,
              padding: EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
              ),
              child: Row(
                children: [
                  Icon(Icons.search, color: Colors.grey),
                  SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Search books or authors...',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.filter_list, color: Colors.grey),
                    onPressed: _showFilterBottomSheet,
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16.0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return ItemList(book: displayedBooks[index]);
                },
                childCount: displayedBooks.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ItemList extends StatelessWidget {
  final Book book;

  ItemList({required this.book});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return BookDetailPage(book: book);
        }));
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Card(
                  elevation: 10,
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Container(
                    width: 135,
                    height: 200,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                          image: NetworkImage(book.imageUrl),
                          fit: BoxFit.cover),
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  child: Consumer<WishlistProvider>(
                    builder: (context, wishlistProvider, child) {
                      bool isWishlisted = wishlistProvider.isWishlisted(book);
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(16),
                            bottomRight: Radius.circular(16),
                          ),
                        ),
                        child: IconButton(
                          iconSize: 24,
                          icon: Icon(
                            isWishlisted
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color:
                                isWishlisted ? Colors.redAccent : Colors.white,
                          ),
                          onPressed: () {
                            wishlistProvider.toggleWishlist(book);
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            SizedBox(width: 16),
            Expanded(
              child: SizedBox(
                height: 200, // Match the image height
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment:
                      MainAxisAlignment.spaceEvenly, // Distribute space evenly
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          book.title,
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4),
                        Text(book.author, style: TextStyle(color: Colors.grey)),
                        SizedBox(height: 8),
                        Row(
                          children: List.generate(5, (index) {
                            return Icon(
                              index < book.rating.floor()
                                  ? Icons.star
                                  : Icons.star_border,
                              color: Colors.amber,
                              size: 16,
                            );
                          }),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '₹${book.price.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: const Color.fromARGB(255, 158, 63, 11),
                          ),
                        ),
                        SizedBox(height: 8), // Space between price and button
                        SizedBox(
                          width: double.infinity, // Make button take full width
                          child: ElevatedButton.icon(
                            onPressed: () {
                              final cart = Provider.of<CartProvider>(context,
                                  listen: false);
                              cart.addItem(book);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content:
                                      Text('${book.title} added to your cart.'),
                                  behavior: SnackBarBehavior.floating,
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                            icon: Icon(Icons.add_shopping_cart, size: 16),
                            label: Text('Add to cart'),
                            style: ElevatedButton.styleFrom(
                              foregroundColor: Colors.white,
                              backgroundColor:
                                  const Color.fromARGB(255, 229, 114, 62),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              textStyle: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FilterPage extends StatefulWidget {
  final String initialSortBy;
  final String initialGenre;
  final int initialRating;

  FilterPage({
    required this.initialSortBy,
    required this.initialGenre,
    required this.initialRating,
  });

  @override
  _FilterPageState createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  late String sortBy;
  late String genre;
  late int rating;

  final List<String> sortOptions = [
    'Featured Titles',
    'Price: Low to High',
    'Price: High to Low',
    'Publication Date',
    'A - Z'
  ];

  final List<String> genres = [
    'Biography',
    'Business & Economics',
    'Children',
    'Cookery',
    'Fiction'
  ];

  @override
  void initState() {
    super.initState();
    sortBy = widget.initialSortBy;
    genre = widget.initialGenre;
    rating = widget.initialRating;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.close, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); // Close the filter sheet
          },
        ),
        title: Text(
          'Filter',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, {
                'sortBy': sortBy,
                'genre': genre,
                'rating': rating,
              }); // Return selected filter values
            },
            child: Text(
              "Apply",
              style: TextStyle(color: Colors.black),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
        child: ListView(
          children: [
            buildSectionTitle("Sort by"),
            ...sortOptions
                .map((option) => buildRadioOption(option, sortBy, (val) {
                      setState(() => sortBy = val!);
                    })),
            SizedBox(height: 20),
            buildSectionTitle("Genre"),
            ...genres.map((option) => buildRadioOption(option, genre, (val) {
                  setState(() => genre = val!);
                })),
            SizedBox(height: 20),
            buildSectionTitle("Average Customer Review"),
            buildRatingOption(5),
            buildRatingOption(4),
            buildRatingOption(3),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, top: 16),
      child: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }

  Widget buildRadioOption(
      String text, String groupValue, Function(String?) onChanged) {
    return RadioListTile<String>(
      contentPadding: EdgeInsets.zero,
      title: Text(text),
      value: text,
      groupValue: groupValue,
      onChanged: onChanged,
      activeColor: Colors.green,
    );
  }

  Widget buildRatingOption(int stars) {
    return RadioListTile<int>(
      contentPadding: EdgeInsets.zero,
      value: stars,
      groupValue: rating,
      onChanged: (val) {
        setState(() => rating = val!);
      },
      activeColor: Colors.green,
      title: Row(
        children: List.generate(5, (index) {
          return Icon(
            index < stars ? Icons.star : Icons.star_border,
            color: index < stars ? Colors.green : Colors.grey,
            size: 20,
          );
        }),
      ),
    );
  }
}
