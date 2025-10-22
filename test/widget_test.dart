import 'package:flutter/material.dart';
import 'package:flutter_epeken/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('HomeScreen menampilkan judul dan produk', (WidgetTester tester) async {
    await tester.pumpWidget(const EpekenApp());

    // Cek judul
    expect(find.text('E-Peken Gresik'), findsOneWidget);

    // Cek produk
    expect(find.text('Es Teh Manis'), findsOneWidget);
    expect(find.text('Nasi Kotak Ayam Bakar'), findsOneWidget);
    expect(find.text('Laptop Asus ROG'), findsOneWidget);
    expect(find.text('Headset Gaming'), findsOneWidget);
  });

  testWidgets('Navigasi ke FAQ Screen', (WidgetTester tester) async {
    await tester.pumpWidget(const EpekenApp());

    // Tekan tombol FAQ di AppBar
    await tester.tap(find.byIcon(Icons.help));
    await tester.pumpAndSettle();

    // Cek apakah sudah pindah ke halaman FAQ
    expect(find.text('FAQ'), findsOneWidget);
  });

  testWidgets('Navigasi ke Login Screen', (WidgetTester tester) async {
    await tester.pumpWidget(const EpekenApp());

    // Tekan tombol Login di AppBar
    await tester.tap(find.byIcon(Icons.person));
    await tester.pumpAndSettle();

    // Cek apakah sudah pindah ke halaman Login
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('Navigasi ke Keranjang lewat BottomNavigation', (WidgetTester tester) async {
    await tester.pumpWidget(const EpekenApp());

    // Tekan bottom nav → Keranjang
    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    // Cek halaman Keranjang terbuka
    expect(find.text('Keranjang'), findsOneWidget);
  });

  testWidgets('Flow belanja: Detail Produk → Keranjang → Checkout → Transaksi', (WidgetTester tester) async {
    await tester.pumpWidget(const EpekenApp());

    // Klik produk di Home (misal Es Teh Manis)
    await tester.tap(find.text('Es Teh Manis'));
    await tester.pumpAndSettle();

    // Cek halaman Detail Produk terbuka
    expect(find.text('Detail Produk'), findsOneWidget);

    // Tekan tombol Tambah ke Keranjang
    await tester.tap(find.text('Tambah ke Keranjang'));
    await tester.pumpAndSettle();

    // Cek halaman Keranjang terbuka
    expect(find.text('Keranjang'), findsOneWidget);

    // Tekan tombol Lanjut ke Checkout
    await tester.tap(find.text('Lanjut ke Checkout'));
    await tester.pumpAndSettle();

    // Cek halaman Checkout terbuka
    expect(find.text('Checkout'), findsOneWidget);

    // Isi alamat
    await tester.enterText(find.byType(TextField), "Jl. Raya Gresik No. 123");
    await tester.pump();

    // Tekan tombol Buat Pesanan
    await tester.tap(find.text('Buat Pesanan'));
    await tester.pumpAndSettle();

    // Cek halaman Transaksi terbuka
    expect(find.text('Transaksi Saya'), findsOneWidget);

    // Cek ada status transaksi
    expect(find.textContaining('Status'), findsWidgets);
  });
}
