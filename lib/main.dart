import 'package:ecom_store/cart.dart';
import 'package:ecom_store/dashnavbar.dart';
import 'package:ecom_store/dashprovider.dart';
import 'package:ecom_store/homescreen.dart';
import 'package:ecom_store/login.dart';
import 'package:ecom_store/orderpage.dart';
import 'package:ecom_store/profilepage.dart';
import 'package:ecom_store/providers/authprovider.dart';
import 'package:ecom_store/providers/cartprovider.dart';
import 'package:ecom_store/providers/wishlistprovider.dart';
import 'package:ecom_store/searchpage.dart';
import 'package:ecom_store/signup.dart';
import 'package:ecom_store/splash.dart';
import 'package:ecom_store/wishlist.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => DashboardProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
        ChangeNotifierProxyProvider<AuthProvider, WishlistProvider>(
          create: (_) => WishlistProvider(null),
          update: (context, auth, previousWishlist) {
            final newWishlistProvider = WishlistProvider(auth);
            newWishlistProvider.loadWishlist();
            return newWishlistProvider;
          },
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashScreen(),
      initialRoute: '/',
      routes: {
        '/orders': (context) => OrderHistoryPage(),
        '/dashboard': (context) => Dashboard(),
        '/search': (context) => SearchPage(),
        '/cart': (context) => CartPage(),
        '/wishlist': (context) => WishlistPage(),
        '/login': (context) => LoginPage(),
        '/register': (context) => SignUpPage(),
        '/home': (context) => Homescreen(),
        '/profile': (context) => ProfilePage(),
      },
    );
  }
}
