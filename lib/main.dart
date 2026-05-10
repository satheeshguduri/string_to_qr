import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'screens/qr_generator_page.dart';

void main() {
  runApp(const StringToQrApp());
}

class StringToQrApp extends StatelessWidget {
  const StringToQrApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seedColor = Color(0xFF146C94);

    return GetMaterialApp(
      title: 'String to QR',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seedColor),
        scaffoldBackgroundColor: const Color(0xFFF6F8FB),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Color(0xFFF6F8FB),
          foregroundColor: Color(0xFF18212F),
          surfaceTintColor: Colors.transparent,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFD6DEE8)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFD6DEE8)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: seedColor, width: 1.4),
          ),
        ),
      ),
      home: const QrGeneratorPage(),
    );
  }
}
