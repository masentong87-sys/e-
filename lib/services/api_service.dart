import 'dart:convert';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;

class ApiService {
  static String get baseUrl {
    if (kIsWeb) {
      return "http://127.0.0.1:4000"; // Web (Chrome)
    } else if (Platform.isAndroid) {
      return "http://10.0.2.2:3000"; // Android Emulator
    } else if (Platform.isIOS) {
      return "http://localhost:3000"; // iOS Simulator
    } else {
      return "http://localhost:3000"; // Default (desktop)
    }
  }

  Future<Map<String, dynamic>?> login(String email, String password) async {
    final roleEndpoints = {
      "admin": "admin_accounts",
      "seller": "seller_accounts",
      "user": "user_accounts",
    };

    for (var entry in roleEndpoints.entries) {
      final uri = Uri.parse("$baseUrl/${entry.value}");
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        final user = data.firstWhere(
          (u) =>
              u["email"]?.toString().toLowerCase() == email.toLowerCase() &&
              u["password"] == password,
          orElse: () => {},
        );

        if (user.isNotEmpty) {
          return {
            "role": entry.key,
            "data": user,
          };
        }
      }
    }

    return null; // tidak ditemukan
  }

  // ===================== 🛒 PRODUK =====================

  Future<List<dynamic>> getProducts({String? status}) async {
    final uri = Uri.parse("$baseUrl/products")
        .replace(queryParameters: status != null ? {"status": status} : null);

    final response = await http.get(uri);
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Gagal memuat produk (${response.statusCode})");
    }
  }

  Future<void> addProduct(Map<String, dynamic> product) async {
    final response = await http.post(
      Uri.parse("$baseUrl/products"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        ...product,
        "status": product["status"] ?? "pending",
      }),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception("Gagal menambahkan produk (${response.statusCode})");
    }
  }

  Future<void> updateProduct(int id, Map<String, dynamic> product) async {
    final response = await http.put(
      Uri.parse("$baseUrl/products/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(product),
    );

    if (response.statusCode != 200) {
      throw Exception("Gagal update produk (${response.statusCode})");
    }
  }

  Future<void> deleteProduct(int id) async {
    final response = await http.delete(Uri.parse("$baseUrl/products/$id"));
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception("Gagal menghapus produk (${response.statusCode})");
    }
  }

  Future<void> updateProductStatus(int id, String status) async {
    final response = await http.patch(
      Uri.parse("$baseUrl/products/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"status": status}),
    );

    if (response.statusCode != 200) {
      throw Exception("Gagal update status produk (${response.statusCode})");
    }
  }
}
