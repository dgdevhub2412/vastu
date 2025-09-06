import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vastu/custom_widget/toast.dart';
import 'package:vastu/widget/product_item.dart';
import 'package:vastu/color/appcolor.dart';
import '../../api/api_service.dart';
import '../api/product_class.dart';
import '../custom_widget/loader.dart';
import '../widget/update.dart';

class ProductScreen extends StatefulWidget {
  final String category;

  const ProductScreen({super.key, required this.category});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  bool isLoading = true;
  List<Item> items = [];
  Set<String> favoritePaths = {};
  bool showUploader = false;

  @override
  void initState() {
    super.initState();
    _loadItems();
    _loadFavorites();
  }

  Future<void> _loadItems() async {
    setState(() => isLoading = true);

    final data = await ApiService.fetchItems(category: widget.category);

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

  Future<void> _toggleFavorite(String imagePath) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (favoritePaths.contains(imagePath)) {
        favoritePaths.remove(imagePath);
      } else {
        favoritePaths.add(imagePath);
      }
    });
    await prefs.setStringList(
      'favorite_${widget.category}',
      favoritePaths.toList(),
    );
  }

  Future<void> _deleteItem(int index) async {
    final item = items[index];

    // Confirmation dialog
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text(
          "Remove Item",
          style: TextStyle(color: mainColor, fontWeight: FontWeight.w500),
        ),
        content: const Text(
          "Are you sure you want to Remove this item?",
          style: TextStyle(color: Colors.black54),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(
              "Cancel",
              style: TextStyle(color: Colors.black54),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: isLoading
                ? CircularProgressIndicator(color: mainColor)
                : Text(
                    "Delete",
                    style: TextStyle(
                      color: mainColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
          ),
        ],
      ),
    );

    if (confirm != true) return;
    setState(() {
      isLoading = true;
    });

    bool success = await ApiService.deleteItem(item.id);
    setState(() {
      isLoading = false;
    });
    if (success) {
      showToast(message: 'Item deleted');
      setState(() {
        items.removeAt(index);
      });
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("❌ Delete failed")));
    }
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
          : RefreshIndicator(
              onRefresh: _loadItems,
              color: mainColor,
              child: items.isEmpty
                  ? Center(
                      child: Text(
                        "No items available",
                        style: TextStyle(fontSize: 15, color: mainColor),
                      ),
                    )
                  : MasonryGridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 15,
                      crossAxisSpacing: 15,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        final image = item.image;
                        final isFavorite = favoritePaths.contains(image);

                        return ProductItem(
                          imagePath: image,
                          price: item.price.toString(),
                          isFavorite: isFavorite,
                          onFavoriteToggle: () => _toggleFavorite(image),
                          onDelete: () => _deleteItem(index),
                          onUpdate: () {
                            ImageUpdater.open(
                              context: context,
                              item: item,
                              onUpdateSuccess: () {
                                _loadItems(); // Refresh UI after update
                              },
                            );
                          },
                        );
                      },
                    ),
            ),
    );
  }
}
