import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vastu/color/appcolor.dart';
import 'package:vastu/custom_widget/toast.dart';

import '../api/api_service.dart';

class ImageUploader extends StatefulWidget {
  final VoidCallback? onUploadSuccess;

  const ImageUploader({
    super.key,
    this.onUploadSuccess
  });

  @override
  State<ImageUploader> createState() => _ImageUploaderState();
}
class _ImageUploaderState extends State<ImageUploader> {
  File? _selectedImage;
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  bool isLoading = false;

  // Category dropdown
  final List<String> _categories = [
    "Statue",
    "Photo Frames",
    "Show Piece",
    "Wall Clock",
    "Wallpaper",
    "Machi"
  ];
  String? _selectedCategory;

  void _openUploadDialog(BuildContext context) {
    final picker = ImagePicker();

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            Future<void> _pickImage(ImageSource source) async {
              final pickedFile = await picker.pickImage(source: source);
              if (pickedFile != null) {
                setState(() {
                  _selectedImage = File(pickedFile.path);
                });
              }
            }

            Future<void> _uploadData() async {
              if (_selectedImage == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please select Image")),
                );
                return;
              }

              if (_selectedCategory == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please select Category")),
                );
                return;
              }

              if (_priceController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please enter Price")),
                );
                return;
              }

              setState(() {
                isLoading = true; // Show loading
              });

              bool success = await ApiService.uploadItem(
                name: _nameController.text.trim(),
                price: _priceController.text.trim(),
                note: _noteController.text.trim(),
                category: _selectedCategory!,
                image: _selectedImage!,
              );
              setState(() {
                isLoading = false; // Show loading
              });

              if (success) {
                Navigator.pop(dialogContext);
                _resetFields();
                showToast(message: 'Product uploaded');
                widget.onUploadSuccess?.call();
                setState(() {});
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("❌ Upload failed")),
                );
              }
            }

            return AlertDialog(
              backgroundColor: Colors.white,
              title: const Center(
                child: Text(
                  'Add Product',
                  style: TextStyle(
                      color: mainColor, fontWeight: FontWeight.w500),
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  children: [
                    if (_selectedImage != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.file(
                          _selectedImage!,
                          height: 150,
                          fit: BoxFit.cover,
                        ),
                      ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => _pickImage(ImageSource.gallery),
                          label: const Icon(Icons.photo_library, size: 20),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: mainColor,
                            foregroundColor: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 20),
                        ElevatedButton.icon(
                          onPressed: () => _pickImage(ImageSource.camera),
                          label: const Icon(Icons.camera_alt, size: 20),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: mainColor,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    category(),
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
                isLoading? SizedBox(
                    height: 25,
                    width: 25,
                    child: CircularProgressIndicator(color: mainColor,strokeWidth: 2,)) :
                GestureDetector(
                  onTap: _uploadData,
                  child: const Card(
                    color: mainColor,
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Text(
                        'Add',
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
      },
    );
  }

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

  Widget category (){
    return Card(
      color: Colors.white,
      shadowColor: mainColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: DropdownButtonFormField<String>(
          value: _selectedCategory,
          decoration: const InputDecoration(
            border: InputBorder.none,
            labelText: "Category",
            labelStyle:
            TextStyle(color: mainColor, fontSize: 15),
          ),
          icon: const Icon(
            Icons.arrow_drop_down,
            color: mainColor,
          ),
          dropdownColor: Colors.white,
          items: _categories.map((String category) {
            return DropdownMenuItem<String>(
              value: category,
              child: Text(category ,style: TextStyle(color: Colors.black54, fontSize: 15),),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedCategory = value;
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () => _openUploadDialog(context),
      backgroundColor: Colors.white,
      child: const Icon(Icons.add_box, color: mainColor, size: 25),
    );
  }

  @override
  void dispose() {
    _priceController.dispose();
    _nameController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _resetFields() {
    _priceController.clear();
    _nameController.clear();
    _noteController.clear();
    _selectedImage = null;
    _selectedCategory = null;
  }
}
