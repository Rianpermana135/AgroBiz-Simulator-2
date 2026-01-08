import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const AgroBizApp());
}

class AgroBizApp extends StatelessWidget {
  const AgroBizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AgroBiz Simulator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3E2723), // Espresso
          primary: const Color(0xFF3E2723),
          secondary: const Color(0xFFD4AF37), // Brass/Gold
          surface: const Color(0xFFFDFBF7), // Cream Paper
          onSurface: const Color(0xFF2D2D2D), // Charcoal
        ),
        textTheme: GoogleFonts.playfairDisplayTextTheme().copyWith(
          titleLarge: GoogleFonts.playfairDisplay(fontWeight: FontWeight.bold, fontSize: 24, letterSpacing: 1.2),
          bodyLarge: GoogleFonts.lato(fontSize: 16),
          bodyMedium: GoogleFonts.lato(fontSize: 14),
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F1EA), // Vintage Paper
        cardTheme: CardThemeData(
          color: const Color(0xFFFFFFFF),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: Color(0xFFE0D5C1), width: 1.5),
          ),
          margin: const EdgeInsets.only(bottom: 12),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF3E2723),
          foregroundColor: Color(0xFFD4AF37),
          centerTitle: true,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFFFFFFF),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFBCAAA4)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFD4AF37), width: 2),
          ),
          prefixStyle: GoogleFonts.lato(fontWeight: FontWeight.bold, color: const Color(0xFF3E2723)),
          labelStyle: GoogleFonts.lato(color: const Color(0xFF5D4037)),
        ),
        sliderTheme: SliderThemeData(
          activeTrackColor: const Color(0xFF3E2723),
          inactiveTrackColor: const Color(0xFFD7CCC8),
          thumbColor: const Color(0xFFD4AF37),
          thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
          trackHeight: 4,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
