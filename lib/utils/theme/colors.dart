import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';

LinearGradient backgroundGradient = const LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    Color(0xFFDCE5F5), // لون في الأعلى (أزرق فاتح)
    Color(0xFFFCE2DE), // لون في الأسفل (وردي خفيف)
  ],
);

Color primaryColor = HexColor("3674B5");
Color secondaryColor = HexColor("3674B5").withOpacity(0.8);
Color floatingShareColor = HexColor("CD6E6E");
const Color textColor = Color(0xFF1E1E1E); // للنص الأساسي
const Color secondaryTextColor = Color(0xFF555555);
const Color hintColor = Color(0xFFAAAAAA);
const Color errorColor = Color(0xFFE74C3C);
const Color successColor = Color(0xFF27AE60);
const Color accentColor = Color(0xFFF4B400); // أصفر للتنبيه

final ThemeData appTheme = ThemeData(
  primaryColor: primaryColor,
  scaffoldBackgroundColor: Colors.white,
  colorScheme: ColorScheme.light(
    primary: primaryColor,
    secondary: secondaryColor,
    error: errorColor,
  ),
  textTheme: GoogleFonts.cairoTextTheme(),
  appBarTheme: AppBarTheme(
    backgroundColor: primaryColor,
    foregroundColor: Colors.white,
    elevation: 0,
  ),
  inputDecorationTheme: InputDecorationTheme(
    hintStyle: const TextStyle(color: hintColor),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: primaryColor),
    ),
    enabledBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: secondaryTextColor),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
    ),
  ),
);
