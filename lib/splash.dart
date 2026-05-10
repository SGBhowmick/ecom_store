import 'dart:async';
import 'package:ecom_store/dashnavbar.dart';
import 'package:ecom_store/dashprovider.dart';
import 'package:ecom_store/intro.dart';
import 'package:ecom_store/providers/wishlistprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Provider.of<WishlistProvider>(context, listen: false).loadWishlist();

    Timer(const Duration(seconds: 2), _checkAuthStatus);
  }

  void _checkAuthStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('user_token');

    Widget destinationPage;

    if (token != null && token.isNotEmpty) {
      Provider.of<DashboardProvider>(context, listen: false).setIndex(0);
      destinationPage = Dashboard();
    } else {
      destinationPage = IntroScreen();
    }

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => destinationPage),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 145, 114, 88),
      body: Center(
        child: Card(
          color: Colors.white,
          elevation: 10,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          shadowColor: const Color.fromARGB(255, 115, 43, 17),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 50.0),
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: const DecorationImage(
                  image: AssetImage(
                      "images/png/icon.png"), // Ensure this asset is in your pubspec.yaml
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
