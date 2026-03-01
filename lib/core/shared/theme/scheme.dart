import 'package:flutter/material.dart';

class ThemeScheme {
  const ThemeScheme({
    required this.backgroundPrimary,
    required this.backgroundSecondary,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.link,
    required this.error,
  });

  factory ThemeScheme.light() {
    return const ThemeScheme(
      backgroundPrimary: Color(0xFFF8FAFC),
      backgroundSecondary: Color(0xFFFFFFFF),
      border: Color(0xFFE2E8F0),
      textPrimary: Color(0xFF0F172A),
      textSecondary: Color(0xFF64748B),
      link: Color(0xFF2563EB),
      error: Color(0xFFDC2626),
    );
  }

  factory ThemeScheme.dark() {
    return const ThemeScheme(
      backgroundPrimary: Color(0xFF020617),
      backgroundSecondary: Color(0xFF0F172A),
      border: Color(0xFF334155),
      textPrimary: Color(0xFFE2E8F0),
      textSecondary: Color(0xFF94A3B8),
      link: Color(0xFF60A5FA),
      error: Color(0xFFF87171),
    );
  }

  final Color backgroundPrimary;
  final Color backgroundSecondary;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color link;
  final Color error;
}
