import 'package:ecom_store/Api/Auth_service.dart';
import 'package:ecom_store/cart.dart';
import 'package:ecom_store/dashprovider.dart';
import 'package:ecom_store/homescreen.dart';
import 'package:ecom_store/searchpage.dart';
import 'package:ecom_store/wishlist.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Dashboard extends StatefulWidget {
  @override
  _DashboardState createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  bool isHovered = false;
  double listheight = 40.0;

  List<Widget>? _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      Homescreen(scaffoldKey: scaffoldKey),
      SearchPage(),
      WishlistPage(),
      CartPage(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final dashboardProvider = Provider.of<DashboardProvider>(context);

    return Scaffold(
      key: scaffoldKey,
      endDrawer: Drawer(
        elevation: 10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(60),
          ),
        ),
        backgroundColor:
            const Color.fromARGB(255, 148, 59, 23).withOpacity(0.9),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              children: [
                SizedBox(height: 200),
                _buildDrawerButton(
                  context,
                  icon: Icons.person,
                  label: "Account",
                  onPressed: () {
                    Navigator.pushNamed(context, '/profile');
                  },
                ),
                SizedBox(height: listheight),
                _buildDrawerButton(
                  context,
                  icon: Icons.shopping_bag,
                  label: "Orders",
                  onPressed: () {
                    Navigator.pushNamed(context, '/orders');
                  },
                ),
                SizedBox(height: listheight),
                _buildDrawerButton(
                  context,
                  icon: Icons.card_giftcard_rounded,
                  label: "Rewards",
                  onPressed: () {},
                ),
                SizedBox(height: listheight),
                _buildDrawerButton(
                  context,
                  icon: Icons.share_rounded,
                  label: "Refer a friend",
                  onPressed: () {},
                ),
                SizedBox(height: listheight),
                _buildDrawerButton(
                  context,
                  icon: Icons.handshake_rounded,
                  label: "Our Stories",
                  onPressed: () {},
                ),
                SizedBox(height: listheight),
                _buildDrawerButton(
                  context,
                  icon: Icons.exit_to_app_rounded,
                  label: "Sign out",
                  onPressed: () {
                    showDialog(
                        barrierColor: Colors.brown.withOpacity(0.5),
                        context: context,
                        builder: (context) => AlertDialog(
                              icon:
                                  Icon(Icons.logout, color: Colors.brown[800]),
                              title: Text('Sign Out',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.brown[800],
                                  )),
                              content:
                                  Text('Are you sure you want to sign out?'),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: Text('Cancel',
                                      style: TextStyle(
                                        color: Colors.brown[800],
                                      )),
                                ),
                                TextButton(
                                  onPressed: () async {
                                    final AuthService _authService =
                                        AuthService();

                                    await _authService.logoutUser();

                                    if (mounted) {
                                      Navigator.pushNamedAndRemoveUntil(
                                          context, '/login', (route) => false);
                                    }
                                  },
                                  child: Text('Sign Out',
                                      style: TextStyle(
                                        color: Colors.red[800],
                                      )),
                                ),
                              ],
                            ));
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      body: _pages?[dashboardProvider.selectedIndex],
      bottomNavigationBar: Container(
        height: 120,
        decoration: BoxDecoration(
          color: Colors.transparent,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            landscapeLayout: BottomNavigationBarLandscapeLayout.centered,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            elevation: 10,
            backgroundColor: const Color.fromARGB(255, 158, 63, 11),
            currentIndex: dashboardProvider.selectedIndex,
            onTap: (index) {
              Provider.of<DashboardProvider>(context, listen: false)
                  .setIndex(index);
            },
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.black54,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: 'Search',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.favorite),
                label: 'Wishlist',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart),
                label: 'Cart',
              ),
            ],
          ),
        ),
      ),
    );
  }

  ElevatedButton _buildDrawerButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        fixedSize: Size(250, 50),
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        disabledBackgroundColor: Colors.white,
        disabledForegroundColor: Colors.black54,
        backgroundColor:
            isHovered ? const Color.fromARGB(255, 158, 63, 11) : Colors.white,
        foregroundColor: isHovered ? Colors.white : Colors.black54,
        elevation: 10,
        shadowColor: Colors.grey,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        surfaceTintColor:
            const Color.fromARGB(255, 158, 63, 11).withOpacity(0.3),
        splashFactory: InkSplash.splashFactory,
      ),
      iconAlignment: IconAlignment.end,
      icon: Icon(icon, color: Colors.black54),
      onPressed: onPressed,
      label: Text(
        label,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
