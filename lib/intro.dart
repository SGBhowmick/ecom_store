import 'package:flutter/material.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  _IntroScreenState createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                child: Image.asset(
                  'images/22.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                child: Image.asset(
                  'images/23.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                child: Image.asset(
                  'images/21.jpg',
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 60,
            left: MediaQuery.of(context).size.width / 2 - 60,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index) {
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 5),
                  width: 30,
                  height: 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.all(Radius.circular(15)),
                    color: _currentPage == index
                        ? const Color.fromARGB(255, 132, 69, 11)
                        : Colors.grey.withOpacity(0.5),
                  ),
                );
              }),
            ),
          ),
          Positioned(
            top: 55,
            right: 8,
            child: TextButton.icon(
              onPressed: () {
                _currentPage == 2
                    ? Navigator.pushNamed(context, '/login')
                    : {
                        _pageController.jumpToPage(2),
                        setState(() {
                          _currentPage = 2;
                        })
                      };
              },
              iconAlignment:
                  _currentPage == 2 ? IconAlignment.start : IconAlignment.end,
              icon: Icon(
                _currentPage == 2 ? null : Icons.arrow_forward_ios,
                color: Colors.white.withOpacity(.6),
              ),
              label: Text(
                _currentPage == 2 ? '  Login' : 'Skip',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: Colors.white.withOpacity(.6),
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: _currentPage == 2
          ? FloatingActionButtonLocation.miniCenterDocked
          : FloatingActionButtonLocation.endFloat,
      floatingActionButton: _currentPage == 2
          ? Align(
              alignment: Alignment.bottomCenter,
              child: Transform.translate(
                offset:
                    Offset(0, -20 * MediaQuery.of(context).devicePixelRatio),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width - 80,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/login');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 158, 63, 11),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: Colors.grey,
                              width: 0.9,
                            ),
                          ),
                          elevation: 10,
                        ),
                        child: const Text(
                          'Login',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: MediaQuery.of(context).size.width - 80,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/register');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 158, 63, 11),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: Colors.grey,
                              width: 0.9,
                            ),
                          ),
                          elevation: 10,
                        ),
                        child: const Text(
                          'Register',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : Container(
              width: 80,
              height: 80,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Transform.translate(
                  offset: Offset(0, -37.8),
                  child: FloatingActionButton(
                    onPressed: () {
                      if (_currentPage == 2) {
                        Navigator.pushNamed(context, '/register');
                      } else {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                    elevation: 10,
                    child: Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                    ),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        color: Colors.grey,
                        width: 0.9,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    backgroundColor: const Color.fromARGB(255, 158, 63, 11),
                  ),
                ),
              ),
            ),
    );
  }
}
