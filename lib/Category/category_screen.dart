import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vastu/Category/categories/machi.dart';
import 'package:vastu/Category/categories/photo_frame.dart';
import 'package:vastu/Category/categories/show_piece.dart';
import 'package:vastu/Category/categories/statue.dart';
import 'package:vastu/Category/categories/wall_clock.dart';
import 'package:vastu/Category/categories/wallpaper.dart';
import 'package:vastu/color/appcolor.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  final List<String> items = const [
    'Statue',
    'Photo Frames',
    'Show Piece',
    'Wall Clock',
    'Wallpaper',
    'Machi',
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisSpacing: 35,
      mainAxisSpacing: 12,
      childAspectRatio: 1.5,
      padding: const EdgeInsets.all(12),
      children: items.map((item) => category(context, item)).toList(),
    );
  }

  void navigateToCategory(BuildContext context, String item) {
    Widget screen;

    switch (item) {
      case 'Statue':
        screen = const Statue();
        break;
      case 'Photo Frames':
        screen = const PhotoFrame();
        break;
      case 'Show Piece':
        screen = const ShowPiece();
        break;
      case 'Wall Clock':
        screen = const WallClock();
        break;
      case 'Wallpaper':
        screen = const Wallpaper();
        break;
      case 'Machi':
        screen = const Machi();
        break;
      default:
        return; // or show a message
    }

    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  Widget category(BuildContext context, String item) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Card(
      elevation: 6,
      shadowColor: mainColor.withOpacity(0.3),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(20),
          topLeft: Radius.circular(20),
          topRight: Radius.circular(5),
          bottomLeft: Radius.circular(5),
        ),
      ),
      child: InkWell(
        onTap: () => navigateToCategory(context, item),
        borderRadius: const BorderRadius.only(
          bottomRight: Radius.circular(20),
          topLeft: Radius.circular(20),
          topRight: Radius.circular(5),
          bottomLeft: Radius.circular(5),
        ),
        child: Stack(
          children: [
            Container(
              height: screenHeight / 8,
              width: screenWidth / 2.5,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    mainColor.withOpacity(0.7),
                    mainColor.withOpacity(0.2),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(color: mainColor.withOpacity(0.8), width: 4),
                borderRadius: const BorderRadius.only(
                  bottomRight: Radius.circular(20),
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(5),
                  bottomLeft: Radius.circular(5),
                ),
              ),
              child: Center(
                child: Text(
                  item,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            // Decorative white lines
            Positioned(
              top: 1,
              right: 25,
              child: Container(width: 70, height: 2, color: Colors.white),
            ),
            Positioned(
              right: 1,
              top: 22,
              child: Container(width: 2, height: 50, color: Colors.white),
            ),
            Positioned(
              left: 25,
              bottom: 1,
              child: Container(width: 70, height: 2, color: Colors.white),
            ),
            Positioned(
              left: 1,
              bottom: 22,
              child: Container(width: 2, height: 50, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
