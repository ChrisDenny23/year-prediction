// theme.dart
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final galaxyTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: Colors.transparent,
  primaryColor: neonBlue,
  textTheme: TextTheme(
    headlineLarge: GoogleFonts.orbitron(
      color: neonBlue,
      fontWeight: FontWeight.bold,
      fontSize: 42,
      letterSpacing: 2.5,
    ),
    bodyLarge: GoogleFonts.montserrat(color: Colors.white, fontSize: 20),
    bodyMedium: GoogleFonts.montserrat(color: Colors.white70, fontSize: 16),
    labelLarge: GoogleFonts.orbitron(
      color: neonPink,
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white.withOpacity(0.06),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16.0),
      borderSide: BorderSide.none,
    ),
    focusColor: neonPink,
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16.0),
      borderSide: BorderSide(color: neonPink, width: 2.0),
    ),
    labelStyle: GoogleFonts.montserrat(color: neonBlue),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: neonPink,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.0)),
      elevation: 16,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
      shadowColor: neonPink.withOpacity(0.2),
      textStyle: GoogleFonts.orbitron(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
      ),
    ),
  ),
);

const neonBlue = Color(0xFF28D7FE);
const neonPink = Color(0xFFEF45C7);
const neonPurple = Color(0xFF6C42EF);
const cardGlassGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0x44ffffff), Color(0x220D1836)],
);

const mainGalaxyGradient = LinearGradient(
  begin: Alignment.topRight,
  end: Alignment.bottomLeft,
  colors: [Color(0xFF1B0537), Color(0xFF0A223D), Color(0xFF242654)],
);

const glassBorderGradient = LinearGradient(
  colors: [neonPink, neonBlue, neonPurple, Colors.white24],
);
