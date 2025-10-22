import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

// 🔹 Import firebase_options (hasil `flutterfire configure`)
import 'firebase_options.dart';

// 🔹 Import routes (semua screen sudah diatur di sini)
import 'routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Inisialisasi Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const EpekenApp());
}

class EpekenApp extends StatelessWidget {
  const EpekenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "E-Peken Gresik",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
        fontFamily: 'Arial',
      ),

      // 🔹 Route utama
      initialRoute: '/',

      // 🔹 Semua route ada di routes.dart
      routes: appRoutes,

      // 🔹 Bisa handle route dinamis kalau perlu kirim arguments
      onGenerateRoute: (settings) {
        return null;
      },
    );
  }
}
