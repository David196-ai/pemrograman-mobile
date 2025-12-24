import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

// Pastikan import ini sesuai dengan nama folder kamu
import 'providers/menu_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. KITA BUNGKUS APLIKASI DENGAN PROVIDER DI SINI
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MenuProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false, // Hilangkan label Debug
        title: 'Kedai Wandiere',
        
        // 2. TEMA WARNA (Krem & Hijau Sage)
        theme: ThemeData(
          scaffoldBackgroundColor: const Color(0xFFFDFDD0), // Background Cream
          primaryColor: const Color(0xFF8FBC8F), // Sage Green
          
          // Mengatur Font Default jadi Poppins
          textTheme: GoogleFonts.poppinsTextTheme(),
          
          colorScheme: ColorScheme.fromSwatch().copyWith(
            secondary: const Color(0xFF556B2F),
          ),
          useMaterial3: true,
        ),
        
        // 3. PANGGIL HALAMAN UTAMA
        home: const HomeScreen(),
      ),
    );
  }
}