import 'dart:convert';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:http/http.dart' as http;
import 'package:vastu/api/product_class.dart';

class ApiService {
  static const String baseUrl = "https://my-s3-backend.onrender.com/api/items";

  static Future<bool> uploadItem({
    required String price,
    required File image,
    required String category,
    String? name,
    String? note,
  }) async {
    try {
      var request = http.MultipartRequest("POST", Uri.parse(baseUrl));

      request.fields['price'] = price;
      request.fields['category'] = category;

      request.files.add(await http.MultipartFile.fromPath("photo", image.path));

      if (name != null && name.isNotEmpty) {
        request.fields['name'] = name;
      }
      if (note != null && note.isNotEmpty) {
        request.fields['note'] = note;
      }

      var response = await request.send();

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("✅ Upload success");
        return true;
      } else {
        print("❌ Upload failed: ${response.statusCode}");
        return false;
      }
    } catch (e) {
      print("⚠️ Error uploading: $e");
      return false;
    }
  }

  static Future<List<Item>> fetchItems({String? category}) async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);

        var items = data.map((item) => Item.fromJson(item)).toList();

        if (category != null && category.isNotEmpty) {
          items = items.where((item) => item.category == category).toList();
        }

        return items;
      } else {
        throw Exception("Failed to fetch items: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("⚠️ Error fetching items: $e");
    }
  }

  static Future<bool> updateItem({
    required String id,
    String? name,
    String? price,
    String? note,
    String? category,
    File? image,
  }) async {
    try {
      var request = http.MultipartRequest("PUT", Uri.parse("$baseUrl/$id"));

      if (name != null) request.fields['name'] = name;
      if (price != null) request.fields['price'] = price;
      if (note != null) request.fields['note'] = note;
      if (category != null) request.fields['category'] = category;

      if (image != null) {
        request.files.add(await http.MultipartFile.fromPath("photo", image.path));
      }

      var response = await request.send();

      if (response.statusCode == 200) {
        print("✅ Update success");
        return true;
      } else {
        print("❌ Update failed: ${response.statusCode}");
        return false;
      }
    } catch (e) {
      print("⚠️ Error updating: $e");
      return false;
    }
  }


  static Future<bool> deleteItem(String id) async {
    try {
      final url = Uri.parse("$baseUrl/$id"); // Assuming your API uses /items/:id
      final response = await http.delete(url);

      if (response.statusCode == 200 || response.statusCode == 204) {
        print("✅ Delete success");
        return true;
      } else {
        print("❌ Delete failed: ${response.statusCode}");
        return false;
      }
    } catch (e) {
      print("⚠️ Error deleting item: $e");
      return false;
    }
  }

  static Future<bool> isAdmin() async {
    final deviceInfoPlugin = DeviceInfoPlugin();
    final android = await deviceInfoPlugin.androidInfo;

    final deviceId = android.id ?? '';
    print('🔍 Device ID: $deviceId');

    const allowedIds = ['AP3A.240905.015.A2'];
    return allowedIds.contains(deviceId);
  }
}
