import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vastu/custom_widget/toast.dart';
import '../api/api_service.dart';
import '../api/product_class.dart';
import '../color/appcolor.dart';

class ImageUpdater extends StatefulWidget {
  final Item item;
  final VoidCallback? onUpdateSuccess;

  const ImageUpdater({
    super.key,
    required this.item,
    this.onUpdateSuccess,
  });

  @override
  State<ImageUpdater> createState() => _ImageUpdaterState();

  static void open({
    required BuildContext context,
    required Item item,
    VoidCallback? onUpdateSuccess,
  }) {
    showDialog(
      context: context,
      builder: (_) => ImageUpdater(
        item: item,
        onUpdateSuccess: onUpdateSuccess,
      ),
    );
  }
}

class _ImageUpdaterState extends State<ImageUpdater> {
  File? _selectedImage;
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  bool isLoading = false;

  final List<String> _categories = [
    "Statue", "Photo Frames", "Show Piece", "Wall Clock", "Wallpaper", "Machi"
  ];
  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.item.name;
    _priceController.text = widget.item.price;
    _noteController.text = widget.item.note;
    _selectedCategory = widget.item.category;
  }

  Future<void> _updateData() async {
    if (_selectedCategory == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Please select Category")));
      return;
    }

    if (_priceController.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Please enter Price")));
      return;
    }

    setState(() => isLoading = true);

    bool success = await ApiService.updateItem(
      id: widget.item.id,
      name: _nameController.text.trim(),
      price: _priceController.text.trim(),
      note: _noteController.text.trim(),
      category: _selectedCategory!,
      image: _selectedImage, // optional, null = keep old
    );

    setState(() => isLoading = false);

    if (success) {
      Navigator.pop(context);
      widget.onUpdateSuccess?.call();
      showToast(message: "Product updated");
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("❌ Update failed")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final picker = ImagePicker();

    return StatefulBuilder(
      builder: (context, setStateSB) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: const Center(
            child: Text(
              'Update Product',
              style: TextStyle(color: mainColor, fontWeight: FontWeight.w500),
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: _selectedImage != null
                      ? Image.file(
                    _selectedImage!,
                    height: 150,
                    fit: BoxFit.cover,
                  )
                      : widget.item.image.isNotEmpty
                      ? Image.network(
                    widget.item.image,
                    height: 150,
                    fit: BoxFit.cover,
                  )
                      : const SizedBox(
                    height: 150,
                    child: Center(child: Text("No Image")),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () async {
                        final picked = await picker.pickImage(source: ImageSource.gallery);
                        if (picked != null) setStateSB(() => _selectedImage = File(picked.path));
                      },
                      label: const Icon(Icons.photo_library, size: 20),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: mainColor,
                        foregroundColor: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 20),
                    ElevatedButton.icon(
                      onPressed: () async {
                        final picked = await picker.pickImage(source: ImageSource.camera);
                        if (picked != null) setStateSB(() => _selectedImage = File(picked.path));
                      },
                      label: const Icon(Icons.camera_alt, size: 20),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: mainColor,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                category(
                  selectedCategory: _selectedCategory,
                  categories: _categories,
                  onChanged: (value) => setStateSB(() => _selectedCategory = value),
                ),
                const SizedBox(height: 10),
                textField(_priceController, 'Price'),
                const SizedBox(height: 10),
                textField(_nameController, 'Name'),
                const SizedBox(height: 10),
                textField(_noteController, 'Details'),
              ],
            ),
          ),
          actions: [
            isLoading
                ? SizedBox(
              height: 25,
              width: 25,
              child: CircularProgressIndicator(color: mainColor, strokeWidth: 2),
            )
                : GestureDetector(
              onTap: _updateData,
              child: const Card(
                color: mainColor,
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Text(
                    'Update',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Helper textField
  Widget textField(TextEditingController controller, String label) {
    return Card(
      color: Colors.white,
      shadowColor: mainColor,
      child: TextField(
        style: TextStyle(color: Colors.black54,fontSize: 15,fontWeight: FontWeight.w500),
        controller: controller,
        cursorColor: mainColor,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: mainColor, fontSize: 15),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.fromLTRB(15, 5, 15, 5),
        ),
      ),
    );
  }

  Widget category({
    required String? selectedCategory,
    required List<String> categories,
    required void Function(String?) onChanged,
  }) {
    return Card(
      color: Colors.white,
      shadowColor: mainColor.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: DropdownButtonFormField<String>(
          value: selectedCategory,
          decoration: const InputDecoration(
            border: InputBorder.none,
            labelText: "Category",
            labelStyle: TextStyle(color: mainColor, fontSize: 15),
          ),
          icon: const Icon(Icons.arrow_drop_down, color: mainColor),
          dropdownColor: Colors.white,
          items: categories.map((category) {
            return DropdownMenuItem<String>(
              value: category,
              child: Text(
                category,
                style: const TextStyle(color: Colors.black54, fontSize: 15),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
