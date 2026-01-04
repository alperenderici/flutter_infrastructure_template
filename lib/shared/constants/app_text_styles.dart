import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Application text styles
///
/// This class provides consistent text styling throughout the application.
/// All text styles use Google Fonts (Roboto) for a professional appearance.
///
/// Naming convention: text{Size}{Weight}
class AppTextStyles {
  // Headings
  static TextStyle heading1 = GoogleFonts.roboto(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );

  static TextStyle heading2 = GoogleFonts.roboto(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  static TextStyle heading3 = GoogleFonts.roboto(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  static TextStyle heading4 = GoogleFonts.roboto(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  // Body text
  static TextStyle bodyLarge = GoogleFonts.roboto(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static TextStyle bodyMedium = GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static TextStyle bodySmall = GoogleFonts.roboto(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  // Special purpose
  static TextStyle button = GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
  );

  static TextStyle caption = GoogleFonts.roboto(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: Colors.grey,
  );

  static TextStyle overline = GoogleFonts.roboto(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.2,
  );

  // Styled variants
  static TextStyle bodyLargeBold = bodyLarge.copyWith(
    fontWeight: FontWeight.w700,
  );

  static TextStyle bodyMediumBold = bodyMedium.copyWith(
    fontWeight: FontWeight.w700,
  );

  static TextStyle bodySmallBold = bodySmall.copyWith(
    fontWeight: FontWeight.w700,
  );
}
