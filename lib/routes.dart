import 'package:flutter/material.dart';

// Import semua screen
import 'screen/home_screen.dart';
import 'screen/cart_screen.dart';
import 'screen/checkout_screen.dart';
import 'screen/panduan_screen.dart';
import 'screen/kontak_screen.dart';
import 'screen/faq_screen.dart';
import 'screen/login_screen.dart';
import 'screen/register_screen.dart';
import 'screen/lokasi_screen.dart';
import 'screen/produk_detail_screen.dart';
import 'screen/transaksi_screen.dart';
import 'screen/seller_profile_screen.dart';
import 'screen/upload_product_screen.dart';
import 'screen/admin_screen.dart';

/// Semua route diatur di sini
final Map<String, WidgetBuilder> appRoutes = {
  '/': (context) => const HomeScreen(),
  '/cart': (context) =>
      CartScreen(cart: const [], onCheckout: _dummyCheckout),
  '/checkout': (context) =>
      CheckoutScreen(total: 0, onSelesai: _dummySelesai),
  '/panduan': (context) => const PanduanScreen(),
  '/kontak': (context) => const KontakScreen(),
  '/faq': (context) => const FAQScreen(),
  '/login': (context) => const LoginScreen(),
  '/register': (context) => const RegisterScreen(),
  '/lokasi': (context) => const LokasiScreen(),
  '/produk_detail': (context) => const ProdukDetailScreen(),
  '/transaksi': (context) => const TransaksiScreen(),

  // Seller & Upload Produk
  '/seller-profile': (context) => const SellerProfileScreen(),
  '/upload-product': (context) => const UploadProductScreen(),

  // Admin
  '/admin': (context) => const AdminScreen(),
};

// Fungsi dummy sementara
void _dummyCheckout(int total) {
  debugPrint("Checkout dummy: Rp$total");
}

void _dummySelesai(Map<String, dynamic> trx) {
  debugPrint("Transaksi selesai dummy: $trx");
}
