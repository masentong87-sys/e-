import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class KontakScreen extends StatelessWidget {
  const KontakScreen({super.key});

  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback? onTap,
    Color startColor = Colors.blueAccent,
    Color endColor = Colors.lightBlueAccent,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [startColor, endColor]),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1), // ✅ fix
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          leading: CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white,
            child: Icon(icon, color: startColor, size: 28),
          ),
          title: Text(
            title,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16),
          ),
          subtitle: Text(
            subtitle,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 16),
        ),
      ),
    );
  }

  void _openMaps(String address) async {
    final query = Uri.encodeComponent(address);
    final url = 'https://www.google.com/maps/search/?api=1&query=$query';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  void _makePhoneCall(String number) async {
    final url = 'tel:$number';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text("Kontak Kami"),
        backgroundColor: Colors.blue.shade800,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Hubungi Kami",
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const SizedBox(height: 10),
          const Text(
            "Kami siap membantu Anda. Pilih metode kontak di bawah ini.",
            style: TextStyle(fontSize: 16, color: Colors.black54, height: 1.4),
          ),
          const SizedBox(height: 20),
          _buildContactCard(
            icon: Icons.location_on,
            title: "Alamat Kantor",
            subtitle:
                "Jl. Dr. Wahidin Sudirohusodo No.60,\nPutat Luar, Randuagung, Kebomas,\nKabupaten Gresik, Jawa Timur 61121",
            startColor: Colors.red.shade400,
            endColor: Colors.red.shade600,
            onTap: () => _openMaps(
                "Jl. Dr. Wahidin Sudirohusodo No.60, Putat Luar, Randuagung, Kebomas, Kabupaten Gresik, Jawa Timur 61121"),
          ),
          _buildContactCard(
            icon: Icons.phone,
            title: "Telepon",
            subtitle: "031-3975454",
            startColor: Colors.blue.shade400,
            endColor: Colors.blue.shade600,
            onTap: () => _makePhoneCall("0313975454"),
          ),
          _buildContactCard(
            icon: Icons.email,
            title: "Email",
            subtitle: "info@epeken-gresik.com",
            startColor: Colors.green.shade400,
            endColor: Colors.green.shade600,
            onTap: () => launchUrl(Uri.parse("mailto:info@epeken-gresik.com")),
          ),
        ],
      ),
    );
  }
}
