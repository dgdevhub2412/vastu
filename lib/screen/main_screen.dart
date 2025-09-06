import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vastu/screen/categories.dart';
import 'package:vastu/color/appcolor.dart';

import '../api/api_service.dart';
import '../widget/upload.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late PageController _pageController;
  final List<String> images = [
    'assets/top/1.png',
    'assets/top/2.jpg',
    'assets/top/3.png',
    'assets/top/4.png',
    'assets/top/5.png',
    'assets/top/6.png',
    'assets/top/7.jpg',
    'assets/top/8.png',
    'assets/top/9.png',
    'assets/top/10.png',
    'assets/top/11.png',
    'assets/top/12.jpg',
    'assets/top/13.jpg',
    'assets/top/14.png',
    'assets/top/15.jpg',
  ];

  int currentPage = 0;
  Timer? _timer;
  bool admin = false;

  @override
  void initState() {
    super.initState();
    _checkAdmin();
    currentPage = images.length * 1000;
    _pageController = PageController(initialPage: currentPage);
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      currentPage++;
      _pageController.animateToPage(
        currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _checkAdmin() async {
    final isAdmin = await ApiService.isAdmin();
    setState(() {
      admin = isAdmin;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,

        centerTitle: false,
        title: Padding(
          padding: const EdgeInsets.only(left: 30),
          child: Text(
            "Welcome to",
            style: GoogleFonts.playfairDisplay(
              fontSize: 25,
              fontWeight: FontWeight.w600,
              color: mainColor,
            ),
          ),
        ),
        actions: [
          Image.asset('assets/logo.png', height: 60),
          const SizedBox(width: 30),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              height: 250,
              width: screenWidth,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    currentPage =
                        index; // <-- Update current page if user swipes
                  },
                  itemBuilder: (context, index) {
                    final imageIndex = index % images.length;
                    return Stack(
                      fit: StackFit.expand,
                      children: [
                        ImageFiltered(
                          imageFilter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                          child: Image.asset(
                            images[imageIndex],
                            fit: BoxFit.cover,
                          ),
                        ),
                        Center(
                          child: Image.asset(
                            images[imageIndex],
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 15),
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: mainColor.withOpacity(0.8),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(18),
                      topRight: Radius.circular(18),
                      topLeft: Radius.circular(5),
                      bottomRight: Radius.circular(5),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Text(
                      '“Create a Home You Love”', // ← smart quotes
                      textAlign: TextAlign.center,
                      style: GoogleFonts.merriweather(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        fontStyle: FontStyle.italic,
                        color: mainColor,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 35,
                  top: 0,
                  child: Container(width: 95, color: Colors.white, height: 2),
                ),
                Positioned(
                  right: 35,
                  bottom: 0,
                  child: Container(width: 95, color: Colors.white, height: 2),
                ),
              ],
            ),

            const SizedBox(height: 20),
            const CategoryScreen(),
          ],
        ),
      ),
      floatingActionButton: admin ? ImageUploader() : null,
    );
  }
}
