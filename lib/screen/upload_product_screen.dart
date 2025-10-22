import 'package:flutter/material.dart';
import '../services/api_service.dart';

class UploadProductScreen extends StatefulWidget {
  final Map<String, dynamic>? product;
  const UploadProductScreen({super.key, this.product});

  @override
  State<UploadProductScreen> createState() => _UploadProductScreenState();
}

class _UploadProductScreenState extends State<UploadProductScreen> {
  final ApiService _apiService = ApiService();
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameCtrl;
  late TextEditingController _priceCtrl;
  late TextEditingController _categoryCtrl;
  late TextEditingController _imageCtrl;
  late TextEditingController _storeCtrl;
  late TextEditingController _locationCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.product?["name"] ?? "");
    _priceCtrl =
        TextEditingController(text: widget.product?["price"]?.toString() ?? "");
    _categoryCtrl =
        TextEditingController(text: widget.product?["category"] ?? "");
    _imageCtrl = TextEditingController(text: widget.product?["image"] ?? "");
    _storeCtrl = TextEditingController(text: widget.product?["store"] ?? "");
    _locationCtrl =
        TextEditingController(text: widget.product?["location"] ?? "");
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) return;

    final productData = {
      "name": _nameCtrl.text.trim(),
      "price": int.tryParse(_priceCtrl.text) ?? 0,
      "category": _categoryCtrl.text.trim(),
      "image": _imageCtrl.text.trim(),
      "store": _storeCtrl.text.trim(),
      "location": _locationCtrl.text.trim(),
    };

    try {
      if (widget.product == null) {
        await _apiService.addProduct(productData);
      } else {
        await _apiService.updateProduct(widget.product!["id"], productData);
      }
      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal simpan produk: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product == null ? "Tambah Produk" : "Edit Produk"),
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  labelText: "Nama Produk",
                  prefixIcon: Icon(Icons.shopping_bag, color: Colors.red),
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? "Harap isi nama produk" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _priceCtrl,
                decoration: const InputDecoration(
                  labelText: "Harga",
                  prefixIcon: Icon(Icons.attach_money, color: Colors.green),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (val) =>
                    val == null || val.isEmpty ? "Harap isi harga" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _categoryCtrl,
                decoration: const InputDecoration(
                  labelText: "Kategori",
                  prefixIcon: Icon(Icons.category, color: Colors.blue),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _imageCtrl,
                decoration: const InputDecoration(
                  labelText: "URL Gambar",
                  prefixIcon: Icon(Icons.image, color: Colors.orange),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _storeCtrl,
                decoration: const InputDecoration(
                  labelText: "Nama Toko",
                  prefixIcon: Icon(Icons.store, color: Colors.purple),
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? "Harap isi nama toko" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _locationCtrl,
                decoration: const InputDecoration(
                  labelText: "Lokasi Toko",
                  prefixIcon: Icon(Icons.location_on, color: Colors.teal),
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? "Harap isi lokasi toko" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _saveProduct,
                icon: const Icon(Icons.save),
                label: const Text("Simpan"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
