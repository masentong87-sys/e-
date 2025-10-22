import 'package:flutter/material.dart';

class SellerProfileScreen extends StatefulWidget {
  const SellerProfileScreen({super.key});

  @override
  State<SellerProfileScreen> createState() => _SellerProfileScreenState();
}

class _SellerProfileScreenState extends State<SellerProfileScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profil Penjual")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 🔹 Nama Toko
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Nama Toko"),
            ),
            const SizedBox(height: 12),

            // 🔹 Alamat
            TextField(
              controller: addressController,
              decoration: const InputDecoration(labelText: "Alamat Toko"),
            ),
            const SizedBox(height: 12),

            // 🔹 Nomor Telepon
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: "Nomor Telepon"),
            ),
            const SizedBox(height: 20),

            // 🔹 Upload Produk (sementara dummy)
            ElevatedButton.icon(
              onPressed: () {
                // nanti bisa diarahkan ke form upload produk
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Fitur upload produk coming soon")),
                );
              },
              icon: const Icon(Icons.upload),
              label: const Text("Upload Produk"),
            ),

            const Spacer(),

            // 🔹 Simpan Profil
            ElevatedButton(
              onPressed: () {
                // Simpan data ke Firestore nanti
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Profil penjual berhasil disimpan")),
                );
              },
              child: const Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}
