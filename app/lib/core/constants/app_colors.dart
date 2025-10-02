import 'package:flutter/material.dart';

// Classe per gestire i colori e i gradienti dell'app
class AppColors {
  // Colori primari
  static const Color primaryBlue = Color(0xFF00D9FF);
  static const Color primaryPurple = Color(0xFF7B2CBF);
  static const Color primaryPink = Color(0xFFFF00E5);

  // Background gradients
  static const Color deepSpace = Color(0xFF0A0E27);
  static const Color darkSpace = Color(0xFF1A1D3A);
  static const Color midSpace = Color(0xFF2D1B69);
  static const Color lightSpace = Color(0xFF4C3299);

  // Colori pianeti
  static const Color mercury = Color(0xFF8C7853);
  static const Color venus = Color(0xFFFFC649);
  static const Color earth = Color(0xFF6B93D6);
  static const Color mars = Color(0xFFCD5C5C);
  static const Color jupiter = Color(0xFFD8CA9D);
  static const Color saturn = Color(0xFFFAD5A5);
  static const Color uranus = Color(0xFF4FD0E7);
  static const Color neptune = Color(0xFF4B70DD);
  static const Color pluto = Color(0xFF9CA1A2);

  // Colori UI
  static const Color cardBackground = Color(0xFF1E213A);
  static const Color glassBackground = Color(0x1AFFFFFF);
  static const Color borderGlow = Color(0x33FFFFFF);

  // Status colors
  static const Color success = Color(0xFF00FF88);
  static const Color warning = Color(0xFFFFAA00);
  static const Color error = Color(0xFFFF4444);
  static const Color info = Color(0xFF00CCFF);

  // Text colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xB3FFFFFF);
  static const Color textTertiary = Color(0x66FFFFFF);

  // Gradients
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [deepSpace, darkSpace, midSpace],
    stops: [0.0, 0.5, 1.0],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [glassBackground, Color(0x0AFFFFFF)],
  );

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryBlue, primaryPurple],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryPurple, primaryPink],
  );

  static const LinearGradient earthGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF4A90E2), Color(0xFF2ECC71)],
  );

  static const LinearGradient marsGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFE74C3C), Color(0xFFD35400)],
  );

  // Box shadows
  static BoxShadow glowShadow(Color color, {double opacity = 0.3, double blurRadius = 20}) {
    return BoxShadow(
      color: color.withOpacity(opacity),
      blurRadius: blurRadius,
      spreadRadius: 2,
    );
  }

  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: primaryBlue.withOpacity(0.1),
      blurRadius: 15,
      offset: const Offset(0, 5),
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.3),
      blurRadius: 10,
      offset: const Offset(0, 2),
    ),
  ];

  // Metodi helper per colori dinamici
  static Color getPlanetColor(int planetIndex) {
    final planets = [
      mercury, venus, earth, mars, jupiter,
      saturn, uranus, neptune, pluto
    ];
    return planets[planetIndex % planets.length];
  }

  static LinearGradient getPlanetGradient(int planetIndex) {
    final gradients = [
      LinearGradient(colors: [mercury, mercury.withOpacity(0.7)]),
      LinearGradient(colors: [venus, venus.withOpacity(0.7)]),
      earthGradient,
      marsGradient,
      LinearGradient(colors: [jupiter, jupiter.withOpacity(0.7)]),
      LinearGradient(colors: [saturn, saturn.withOpacity(0.7)]),
      LinearGradient(colors: [uranus, uranus.withOpacity(0.7)]),
      LinearGradient(colors: [neptune, neptune.withOpacity(0.7)]),
      LinearGradient(colors: [pluto, pluto.withOpacity(0.7)]),
    ];
    return gradients[planetIndex % gradients.length];
  }
}