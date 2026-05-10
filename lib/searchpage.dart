// lib/search_page.dart
import 'package:ecom_store/detailsscreen.dart';
import 'package:ecom_store/itemselectedscreen.dart';
import 'package:ecom_store/models.dart/bookmodel.dart';
import 'package:ecom_store/models.dart/categorymodel.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();

  late TabController _tabController;
  late List<Book> newReleases, artsBooks, historyBooks;

  List<dynamic> _searchResults = [];

  @override
  void initState() {
    super.initState();
    // Setup for TabBar
    _tabController = TabController(length: 4, vsync: this);

    // Prepare data for the discovery (tab) view
    newReleases = List<Book>.from(allBooks)
      ..sort((a, b) => b.releaseDate.compareTo(a.releaseDate));
    artsBooks =
        allBooks.where((book) => book.genre == 'Art & Photography').toList();
    historyBooks = allBooks.where((book) => book.genre == 'History').toList();

    // Listener for the search bar
    _searchController.addListener(_performSearch);
  }

  @override
  void dispose() {
    _searchController.removeListener(_performSearch);
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  /// Performs a global search across categories and books.
  void _performSearch() {
    final query = _searchController.text.toLowerCase().trim();

    if (query.isEmpty) {
      setState(() {
        _searchResults.clear();
      });
      return;
    }

    final List<dynamic> results = [];
    final Set<String> addedBookTitles = {};
    final matchingCategories = categories
        .where((category) => category.title.toLowerCase().contains(query))
        .toList();

    if (matchingCategories.isNotEmpty) {
      results.add("Categories");
      results.addAll(matchingCategories);
    }

    final matchingBooks = allBooks.where((book) {
      final doesMatch = book.title.toLowerCase().contains(query) ||
          book.author.toLowerCase().contains(query) ||
          book.description.toLowerCase().contains(query);

      if (doesMatch && !addedBookTitles.contains(book.title)) {
        addedBookTitles.add(book.title);
        return true;
      }
      return false;
    }).toList();

    if (matchingBooks.isNotEmpty) {
      results.add("Books"); // Add a header
      results.addAll(matchingBooks);
    }

    setState(() {
      _searchResults = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isSearching = _searchController.text.isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20.0),
            // --- Search Bar ---
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search books, authors, genres...',
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  suffixIcon: isSearching
                      ? IconButton(
                          icon: Icon(Icons.clear, color: Colors.grey),
                          onPressed: () => _searchController.clear(),
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            Expanded(
              child:
                  isSearching ? _buildSearchResults() : _buildDiscoveryView(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiscoveryView() {
    return Column(
      children: [
        TabBar(
          controller: _tabController,
          indicatorAnimation: TabIndicatorAnimation.elastic,
          isScrollable: true,
          automaticIndicatorColorAdjustment: true,
          labelColor: Colors.brown[800],
          unselectedLabelColor: Colors.grey[500],
          labelStyle: TextStyle(fontSize: 28.0, fontWeight: FontWeight.bold),
          unselectedLabelStyle:
              TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
          dividerColor: Colors.transparent,
          splashBorderRadius: BorderRadius.all(Radius.circular(50)),
          indicator: UnderlineTabIndicator(
            borderSide: BorderSide(width: 3.0, color: Colors.brown[800]!),
            insets: EdgeInsets.symmetric(horizontal: 16.0),
          ),
          tabs: [
            Tab(text: 'Genre'),
            Tab(text: 'New Release'),
            Tab(text: 'The Arts'),
            Tab(text: 'History'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildCategoryGrid(),
              _buildBookListView(newReleases),
              _buildBookListView(artsBooks),
              _buildBookListView(historyBooks),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSearchResults() {
    if (_searchResults.isEmpty) {
      return Center(
        child: Text(
          'No results found for "${_searchController.text}"',
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16.0),
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final item = _searchResults[index];

        // Render the item based on its type
        if (item is String) {
          // This is a header
          return Padding(
            padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
            child: Text(item,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700])),
          );
        } else if (item is Category) {
          return _CategoryListItem(category: item);
        } else if (item is Book) {
          return _BookListItem(book: item);
        }
        return SizedBox.shrink(); // Failsafe
      },
    );
  }

  // --- Reusable Widgets for Discovery View ---
  Widget _buildCategoryGrid() {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.85),
      padding: EdgeInsets.all(16.0),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        return InkWell(
          onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => ListScreen(initialGenre: category.title))),
          borderRadius: BorderRadius.circular(16.0),
          child: Card(
            elevation: 4.0,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.0)),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(category.imageUrl, fit: BoxFit.cover),
                Container(
                    decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.7)
                ], begin: Alignment.topCenter, end: Alignment.bottomCenter))),
                Positioned(
                    bottom: 12,
                    left: 12,
                    right: 12,
                    child: Text(category.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20))),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBookListView(List<Book> books) {
    return ListView.builder(
      padding: EdgeInsets.all(16.0),
      itemCount: books.length,
      itemBuilder: (context, index) => _BookListItem(book: books[index]),
    );
  }
}

// --- Reusable Widgets for Search Results & Discovery View ---
class _BookListItem extends StatelessWidget {
  final Book book;
  const _BookListItem({required this.book});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => BookDetailPage(book: book))),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.network(book.imageUrl,
                    width: 80, height: 120, fit: BoxFit.cover)),
            SizedBox(width: 16.0),
            Expanded(
                child: SizedBox(
                    height: 120,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(book.title,
                                style: TextStyle(
                                    fontSize: 17, fontWeight: FontWeight.bold),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis),
                            SizedBox(height: 4),
                            Text('by ${book.author}',
                                style: TextStyle(color: Colors.grey[600])),
                          ],
                        ),
                        Text('₹${book.price.toStringAsFixed(2)}',
                            style: TextStyle(
                                color: Colors.brown[800],
                                fontSize: 16,
                                fontWeight: FontWeight.bold)),
                      ],
                    ))),
          ],
        ),
      ),
    );
  }
}

class _CategoryListItem extends StatelessWidget {
  final Category category;
  const _CategoryListItem({required this.category});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      child: ListTile(
        leading: Icon(Icons.category, color: category.color),
        title: Text(category.title),
        subtitle: Text("Genre"),
        trailing: Icon(Icons.chevron_right),
        onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => ListScreen(initialGenre: category.title))),
      ),
    );
  }
}
