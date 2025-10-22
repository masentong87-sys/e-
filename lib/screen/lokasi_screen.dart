import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LokasiScreen extends StatelessWidget {
  const LokasiScreen({super.key});

  // Link Google Maps
  final String mapUrl = 'https://maps.app.goo.gl/b6hVBtXnradLc8BV6';

  // Fungsi untuk membuka URL
  Future<void> _openMap() async {
    final Uri uri = Uri.parse(mapUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      // Jika gagal, tampilkan alert
      throw 'Tidak bisa membuka link peta';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lokasi"),
        backgroundColor: Colors.red,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Gambar lokasi dengan debug otomatis + fallback
            GestureDetector(
              onTap: _openMap,
              child: SizedBox(
                height: 300,
                width: double.infinity,
                child: Image.asset(
                  'assets/lokasi.png', // pastikan path & nama file benar
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    // Widget fallback jika gambar gagal
                    return Container(
                      color: Colors.grey[300],
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.error, color: Colors.red, size: 50),
                            const SizedBox(height: 10),
                            const Text(
                              'Gambar tidak ditemukan!',
                              style: TextStyle(color: Colors.red, fontSize: 16),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'Pastikan file ada di folder assets dan path benar.',
                              style: TextStyle(color: Colors.black87, fontSize: 14),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 5),
                            Text(
                              'Path dicoba: assets/lokasi.png',
                              style: const TextStyle(color: Colors.black54, fontSize: 12),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              'Error: $error',
                              style: const TextStyle(color: Colors.black54, fontSize: 12),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Tombol buka Google Maps
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ElevatedButton.icon(
                onPressed: _openMap,
                icon: const Icon(Icons.map),
                label: const Text("Buka Lokasi di Google Maps"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                ),
              ),
            ),

            const SizedBox(height: 20),
            const Divider(),

            // Info alamat toko / lokasi
            const ListTile(
              leading: Icon(Icons.location_on, color: Colors.red),
              title: Text("Alamat Toko"),
              subtitle: Text(
                  "Jl. Dr. Wahidin Sudirohusodo No.60, Putat Luar, Randuagung, Kec. Kebomas, Kabupaten Gresik, Jawa Timur 61121"),
            ),
            const ListTile(
              leading: Icon(Icons.phone, color: Colors.green),
              title: Text("Kontak"),
              subtitle: Text("+0313975454"),
            ),
          ],
        ),
      ),
    );
  }
}
