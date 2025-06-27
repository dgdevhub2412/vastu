import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vastu/Category/product%20item/product_item.dart';
import 'package:vastu/Category/product%20utils/product_utils.dart';
import 'package:vastu/color/appcolor.dart';
import 'package:vastu/widget/loader.dart';

class PhotoFrame extends StatefulWidget {
  const PhotoFrame({super.key});

  @override
  State<PhotoFrame> createState() => _PhotoFrameState();
}

class _PhotoFrameState extends State<PhotoFrame> {
     final List<Map<String, String>> items = productsByCategory["Photo Frames"]!;


 bool isLoading = true;
  Set<String> favoritePaths = {};

  @override
  void initState() {
    super.initState();
    _loadFavorites();
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        isLoading = false;
      });
    });
  }

  Future<void> _loadFavorites() async {
    final prefs =
        await SharedPreferences.getInstance(); // Get access to local storage
    final stored =
        prefs.getStringList('favorite_statue') ?? []; // Read list by key
    setState(() {
      favoritePaths = stored.toSet(); // Convert list to Set and assign to state
    });
  }

  Future<void> _toggleFavorite(String imagePath) async {
    final prefs = await SharedPreferences.getInstance(); // Local storage access
    setState(() {
      if (favoritePaths.contains(imagePath)) {
        favoritePaths.remove(imagePath); // Unfavorite
      } else {
        favoritePaths.add(imagePath); // Mark as favorite
      }
    });
    await prefs.setStringList(
      'favorite_statue',
      favoritePaths.toList(),
    ); // Save updated list
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new, color: mainColor,size: 18,),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,

        title: Text(
            "Photo Frames",
            style: GoogleFonts.playfairDisplay(
              fontSize: 25,
              fontWeight: FontWeight.w600,
              color: mainColor,
            ),
          ),
      ),
       body:isLoading
          ? const Loader()
          : MasonryGridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: 15,
        crossAxisSpacing: 15,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        itemCount: items.length,
        itemBuilder: (context, index) {
                final item = items[index];
                final image = item['image']!;
                final isFavorite = favoritePaths.contains(image);

                return ProductItem(
                  imagePath: image,
                  price: item['price']!,
                  isFavorite: isFavorite,
                  onFavoriteToggle: () => _toggleFavorite(image),
                );
              },
              
      ),
    );
  }
}