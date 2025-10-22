import 'package:flutter/material.dart';

class PanduanScreen extends StatelessWidget {
  const PanduanScreen({super.key});

  Widget stepCard(int step, IconData icon, String title, String description) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.blue.shade100,
              child: Icon(icon, color: Colors.blue.shade800, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Step $step: $title",
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 14, height: 1.4),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text("Panduan Belanja"),
        backgroundColor: Colors.blue.shade800,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Panduan Belanja di E-Peken Gresik",
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const SizedBox(height: 10),
          const Text(
            "Ikuti langkah-langkah berikut agar pengalaman belanjamu lebih mudah dan nyaman.",
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
          const SizedBox(height: 20),
          stepCard(
            1,
            Icons.search,
            "Cari Produk",
            "Gunakan kolom pencarian atau pilih kategori untuk menemukan produk favoritmu.",
          ),
          stepCard(
            2,
            Icons.add_shopping_cart,
            "Tambahkan ke Keranjang",
            "Pilih produk yang diinginkan dan tambahkan ke keranjang belanja.",
          ),
          stepCard(
            3,
            Icons.payment,
            "Checkout & Pengiriman",
            "Lanjutkan ke checkout, isi alamat pengiriman, dan pilih metode pembayaran.",
          ),
          stepCard(
            4,
            Icons.check_circle,
            "Selesaikan Pembayaran",
            "Konfirmasi pembayaranmu dan tunggu produk dikirim ke alamatmu.",
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: const [
                Icon(Icons.info, color: Colors.blue, size: 28),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    "Tips: Selalu periksa ulang keranjang belanja sebelum melakukan pembayaran agar tidak ada produk yang terlewat.",
                    style: TextStyle(fontSize: 14, color: Colors.black87, height: 1.4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
