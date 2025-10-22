import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../models/product_model.dart';

class AddEditProductScreen extends StatefulWidget {
  final Product? product;
  const AddEditProductScreen({super.key, this.product});

  @override
  State<AddEditProductScreen> createState() => _AddEditProductScreenState();
}

class _AddEditProductScreenState extends State<AddEditProductScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();
  final _stockController = TextEditingController();
  final _storeController = TextEditingController();
  final _locationController = TextEditingController();

  File? _imageFile;
  String? _imageUrl;

  @override
  void initState() {
    super.initState();
    if (widget.product != null) {
      _nameController.text = widget.product!.name;
      _descController.text = widget.product!.description;
      _priceController.text = widget.product!.price.toString();
      _stockController.text = widget.product!.stock.toString();
      _storeController.text = widget.product!.store;
      _locationController.text = widget.product!.location;
      _imageUrl = widget.product!.imageUrl;
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      if (!mounted) return;
      setState(() {
        _imageFile = File(picked.path);
      });
    }
  }

  Future<String> _uploadImage(File file) async {
    final ref = FirebaseStorage.instance
        .ref()
        .child('products/${DateTime.now().millisecondsSinceEpoch}');
    final uploadTask = ref.putFile(file);
    final snapshot = await uploadTask;
    return await snapshot.ref.getDownloadURL();
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) return;

    String? imageUrl = _imageUrl;
    if (_imageFile != null) {
      imageUrl = await _uploadImage(_imageFile!);
    }

    if (!mounted) return;

    final product = Product(
      id: widget.product?.id,
      name: _nameController.text.trim(),
      description: _descController.text.trim(),
      price: double.parse(_priceController.text),
      stock: int.parse(_stockController.text),
      imageUrl: imageUrl ?? '',
      store: _storeController.text.trim(),
      location: _locationController.text.trim(),
    );

    final productsRef = FirebaseFirestore.instance.collection('products');

    if (widget.product == null) {
      await productsRef.add(product.toMap());
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Produk ditambahkan")));
    } else {
      await productsRef.doc(widget.product!.id).update(product.toMap());
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Produk diperbarui")));
    }

    if (mounted) Navigator.pop(context);
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType inputType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: inputType,
          maxLines: maxLines,
          decoration: InputDecoration(
            labelText: label,
            border: InputBorder.none,
            prefixIcon: Icon(icon, color: Colors.blueAccent),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.product == null ? "Tambah Produk" : "Edit Produk"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Gambar produk
              GestureDetector(
                onTap: _pickImage,
                child: Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Container(
                    height: 180,
                    width: double.infinity,
                    alignment: Alignment.center,
                    child: _imageFile != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(_imageFile!,
                                height: 180,
                                width: double.infinity,
                                fit: BoxFit.cover),
                          )
                        : _imageUrl != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(_imageUrl!,
                                    height: 180,
                                    width: double.infinity,
                                    fit: BoxFit.cover),
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(Icons.add_a_photo,
                                      size: 50, color: Colors.grey),
                                  SizedBox(height: 8),
                                  Text("Tambah Gambar Produk",
                                      style: TextStyle(color: Colors.grey)),
                                ],
                              ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              _buildTextField(
                controller: _nameController,
                label: "Nama Produk",
                icon: Icons.shopping_bag,
                validator: (v) =>
                    v!.isEmpty ? "Nama produk harus diisi" : null,
              ),
              _buildTextField(
                controller: _descController,
                label: "Deskripsi",
                icon: Icons.description,
                maxLines: 3,
              ),
              _buildTextField(
                controller: _priceController,
                label: "Harga",
                icon: Icons.attach_money,
                inputType: TextInputType.number,
                validator: (v) => v!.isEmpty ? "Harga harus diisi" : null,
              ),
              _buildTextField(
                controller: _stockController,
                label: "Stok",
                icon: Icons.inventory,
                inputType: TextInputType.number,
                validator: (v) => v!.isEmpty ? "Stok harus diisi" : null,
              ),
              _buildTextField(
                controller: _storeController,
                label: "Nama Toko",
                icon: Icons.store,
                validator: (v) => v!.isEmpty ? "Nama toko harus diisi" : null,
              ),
              _buildTextField(
                controller: _locationController,
                label: "Lokasi Toko",
                icon: Icons.location_on,
                validator: (v) => v!.isEmpty ? "Lokasi toko harus diisi" : null,
              ),

              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _saveProduct,
                  icon: const Icon(Icons.save),
                  label: Text(
                    widget.product == null
                        ? "Tambah Produk"
                        : "Simpan Perubahan",
                    style: const TextStyle(fontSize: 16),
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
