import 'package:flutter/material.dart';

/// App-wide constants for Yo'lchi Taxi — Modern Premium Taxi Theme
class AppConstants {
  AppConstants._();

  // ── App Info ──
  static const String appName = "Yo'lchi Taxi";
  static const String appTagline = "Tez, qulay, arzon";

  // ── Background Colors ──
  static const Color bgPrimary = Color(0xFF101014);
  static const Color bgSecondary = Color(0xFF18181E);
  static const Color bgCard = Color(0xFF1F1F28);
  static const Color bgCardLight = Color(0xFF28283A);
  static const Color bgInput = Color(0xFF22222E);
  static const Color bgElevated = Color(0xFF2A2A38);

  // ── Accent Colors — Taxi ──
  static const Color taxiYellow = Color(0xFFFFC107);
  static const Color taxiAmber = Color(0xFFFFAB00);
  static const Color taxiGold = Color(0xFFFFD54F);
  static const Color taxiOrange = Color(0xFFFF9100);

  // ── White Card Colors ──
  static const Color whiteCard = Color(0xFFF5F5F5);
  static const Color warmWhite = Color(0xFFFFFDE7);
  static const Color lightGrey = Color(0xFFE8E8E8);

  // ── Text Colors ──
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textLight = Color(0xFFD4D4DC);
  static const Color textMuted = Color(0xFF8E8E9A);
  static const Color textDark = Color(0xFF1A1A2E);

  // ── Status Colors ──
  static const Color success = Color(0xFF00E676);
  static const Color successDark = Color(0xFF00C853);
  static const Color error = Color(0xFFFF5252);
  static const Color info = Color(0xFF448AFF);

  // ── Gradients ──
  static const LinearGradient yellowGradient = LinearGradient(
    colors: [Color(0xFFFFC107), Color(0xFFFF9800)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [Color(0xFF101014), Color(0xFF18181E)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFFFFD54F), Color(0xFFFFC107), Color(0xFFFF9800)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient greenGradient = LinearGradient(
    colors: [Color(0xFF00E676), Color(0xFF00C853)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient blueGradient = LinearGradient(
    colors: [Color(0xFF42A5F5), Color(0xFF1E88E5)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient purpleGradient = LinearGradient(
    colors: [Color(0xFFAB47BC), Color(0xFF7B1FA2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ── Dimensions ──
  static const double radiusXs = 8.0;
  static const double radiusSm = 14.0;
  static const double radiusMd = 20.0;
  static const double radiusLg = 28.0;
  static const double radiusXl = 36.0;
  static const double padSm = 8.0;
  static const double padMd = 16.0;
  static const double padLg = 24.0;
  static const double padXl = 32.0;
  static const double btnHeight = 56.0;

  // ── Map Defaults ──
  static const double defaultLat = 41.2995;
  static const double defaultLng = 69.2401;
  static const double defaultZoom = 14.0;
}
