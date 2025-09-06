import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vastu/Category/product item/product_item.dart';
import 'package:vastu/color/appcolor.dart';
import 'package:vastu/widget/loader.dart';
import 'package:vastu/widget/upload.dart';
import '../../api/api_service.dart';
import '../api/product_class.dart';

class CategoryScreen extends StatefulWidget {
  final String category; // 👈 dynamic category

  const CategoryScreen({super.key, required this.category});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  bool isLoading = true;
  List<Item> items = [];
  Set<String> favoritePaths = {};
  bool showUploader = false;

  @override
  void initState() {
    super.initState();
    _checkAdmin();
    _loadItems();
    _loadFavorites();
  }

  Future<void> _loadItems() async {
    setState(() => isLoading = true);

    // Example: this widget is Statue category
    final data = await ApiService.fetchItems(category: "statue");

    setState(() {
      items = data;
      isLoading = false;
    });
  }


  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList('favorite_${widget.category}') ?? [];
    setState(() {
      favoritePaths = stored.toSet();
    });
  }

  Future<void> _checkAdmin() async {
    final isAdmin = await ApiService.isAdmin();
    setState(() {
      showUploader = isAdmin;
    });
  }

  Future<void> _toggleFavorite(String imagePath) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (favoritePaths.contains(imagePath)) {
        favoritePaths.remove(imagePath);
      } else {
        favoritePaths.add(imagePath);
      }
    });
    await prefs.setStringList('favorite_${widget.category}', favoritePaths.toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios_new, color: mainColor, size: 18),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        title: Text(
          widget.category,
          style: GoogleFonts.playfairDisplay(
            fontSize: 25,
            fontWeight: FontWeight.w600,
            color: mainColor,
          ),
        ),
      ),
      body: isLoading
          ? const Loader()
          : MasonryGridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: 15,
        crossAxisSpacing: 15,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          final image = item['image'] ?? "";
          final isFavorite = favoritePaths.contains(image);

          return ProductItem(
            imagePath: image,
            price: item['price'] ?? "0",
            isFavorite: isFavorite,
            onFavoriteToggle: () => _toggleFavorite(image),
          );
        },
      ),
      floatingActionButton: showUploader
          ? ImageUploader(
        onUploadSuccess: _loadItems,
        // 👇 pass category into uploader too
      )
          : null,
    );
  }
}
