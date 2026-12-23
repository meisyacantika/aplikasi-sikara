import 'package:flutter/material.dart';

/// Palet warna utama SIKARA sesuai panduan desain.
class SikaraColors {
  SikaraColors._();

  static const Color primary = Color(0xFF274D16);
  static const Color secondary = Color(0xFF4C8A2C);
  static const Color tertiary = Color(0xFFEBF5E7);
  static const Color neutral = Color(0xFF1F2923);

  // Turunan halus dari palet utama untuk latar, teks sekunder, dan status.
  static const Color pageBackground = Color(0xFFF3F8F1);
  static const Color cardSurface = Colors.white;
  static const Color softSurface = Color(0xFFF4FAF2);
  static const Color pillHighlight = Color(0xFFD6EECA);
  static const Color badgeBright = Color(0xFF9DE670);
  static const Color mutedText = Color(0xFF5A685E);
  static const Color borderSubtle = Color(0xFFE2EDE0);

  // Status peringatan (penuh / notifikasi).
  static const Color danger = Color(0xFFC62828);
  static const Color dangerSoft = Color(0xFFFDECEC);
}
