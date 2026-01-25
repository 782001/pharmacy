import 'package:flutter/material.dart';

class AppColors {
  static const Color kPrimaryColor = Color(0xFF003D34);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey600 = Color(0xFF757575);
  static const Color tealDark = Color(0xFF004D40);
  static const Color tealLight = Color(0xFF00BFA5);
  static const Color accentGreen = Color(0xFF01C9AF);

  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey300 = Color(0xFFE0E0E0);
  static const Color red = Colors.red;
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color teal = Color(0xFF009688);
  static const Color grey700 = Color(0xFF616161);
  static const Color mintGreen = Color(0xFF00AD98);
  static const Color grey400 = Color(0xFFBDBDBD);
}

class HexColor extends Color {
  static int _getColorFromHex(String hexColor) {
    hexColor = hexColor.toUpperCase().replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "0xff$hexColor";
    }
    return int.parse(hexColor, radix: 16);
  }

  HexColor(final String hexColor) : super(_getColorFromHex(hexColor));
}
