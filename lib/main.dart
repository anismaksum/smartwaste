import 'package:flutter/material.dart';
// Pastikan folder 'screens' sudah dibuat dan file di dalamnya sudah ada
import 'screens/login_screen.dart';

void main() {
  runApp(const SmartWasteApp());
}

class SmartWasteApp extends StatelessWidget {
  const SmartWasteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartWaste UTS',

      // KONFIGURASI TEMA ECO-MINIMALISM (Poin 4 Tugas)
      theme: ThemeData(
        useMaterial3: true,
        // Menyamakan brightness di ColorScheme dan ThemeData untuk memperbaiki error
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2ECC71),
          brightness: Brightness.dark, // Memperbaiki error Assertion failed
          primary: const Color(0xFF2ECC71),
          surface: const Color(0xFF1A2C2E),
        ),
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(
          0xFF0D1B1E,
        ), // Latar belakang gelap sesuai referensi
        // Kustomisasi teks agar lebih minimalis
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
          ),
          bodyMedium: TextStyle(color: Colors.white70),
        ),
      ),

      // Mengarahkan ke halaman Login sebagai awal aplikasi
      home: const LoginScreen(),
    );
  }
}
