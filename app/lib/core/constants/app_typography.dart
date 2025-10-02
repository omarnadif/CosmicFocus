import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  // Hero titles
  static TextStyle heroTitle = GoogleFonts.orbitron(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    letterSpacing: 2,
  );

  // Section titles
  static TextStyle sectionTitle = GoogleFonts.spaceGrotesk(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.5,
  );

  // Body text
  static TextStyle body = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.6,
  );

  // Numbers/Stats
  static TextStyle stats = GoogleFonts.rajdhani(
    fontSize: 28,
    fontWeight: FontWeight.bold,
  );

  // Buttons
  static TextStyle button = GoogleFonts.exo2(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 1,
  );
}