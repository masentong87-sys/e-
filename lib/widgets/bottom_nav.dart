import 'package:flutter/material.dart';
import '../screen/home_screen.dart';
import '../screen/panduan_screen.dart';
import '../screen/kontak_screen.dart';
import '../screen/faq_screen.dart';
import '../screen/login_screen.dart';
import '../screen/lokasi_screen.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: currentIndex,
      selectedItemColor: Colors.red,
      unselectedItemColor: Colors.black,
      onTap: (index) {
        onTap(index);

        switch (index) {
          case 0:
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomeScreen()),
            );
            break;
          case 1:
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const PanduanScreen()),
            );
            break;
          case 2:
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const KontakScreen()),
            );
            break;
          case 3:
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const FAQScreen()),
            );
            break;
          case 4:
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
            );
            break;
          case 5:
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LokasiScreen()),
            );
            break;
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
        BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Panduan"),
        BottomNavigationBarItem(icon: Icon(Icons.contact_support), label: "Kontak"),
        BottomNavigationBarItem(icon: Icon(Icons.help), label: "FAQ"),
        BottomNavigationBarItem(icon: Icon(Icons.login), label: "Masuk"),
        BottomNavigationBarItem(icon: Icon(Icons.location_on), label: "Lokasi"),
      ],
    );
  }
}
