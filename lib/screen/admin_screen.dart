import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final ApiService _apiService = ApiService();
  List<dynamic> _pendingProducts = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _fetchPendingProducts();
  }

  Future<void> _fetchPendingProducts() async {
    setState(() => _loading = true);
    try {
      final data = await _apiService.getProducts(status: "pending");
      setState(() => _pendingProducts = data);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal memuat produk pending: $e")),
        );
      }
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _updateStatus(int id, String status) async {
    try {
      await _apiService.updateProductStatus(id, status);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Produk #$id berhasil $status")),
        );
      }
      _fetchPendingProducts(); // refresh list
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal update status: $e")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Panel - Verifikasi Produk"),
        backgroundColor: Colors.red,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _pendingProducts.isEmpty
              ? const Center(child: Text("Tidak ada produk pending"))
              : ListView.builder(
                  itemCount: _pendingProducts.length,
                  itemBuilder: (context, index) {
                    final p = _pendingProducts[index];
                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: ListTile(
                        leading: p["image"] != null &&
                                p["image"].toString().isNotEmpty
                            ? (p["image"].toString().startsWith("http")
                                ? Image.network(p["image"], width: 50, height: 50, fit: BoxFit.cover)
                                : Image.asset(p["image"], width: 50, height: 50, fit: BoxFit.cover))
                            : const Icon(Icons.image, size: 40),
                        title: Text(p["name"] ?? "Tanpa Nama"),
                        subtitle: Text("Rp${p["price"]} - Toko: ${p["store"] ?? "-"}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.check, color: Colors.green),
                              onPressed: () => _updateStatus(p["id"], "approved"),
                              tooltip: "Setujui",
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, color: Colors.red),
                              onPressed: () => _updateStatus(p["id"], "rejected"),
                              tooltip: "Tolak",
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
