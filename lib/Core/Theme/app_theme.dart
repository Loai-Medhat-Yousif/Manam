import 'package:flutter/material.dart';

class AppThemes {
  static ThemeData apptheme = ThemeData(
    fontFamily: 'Lilita',
    scaffoldBackgroundColor: Colors.black,
    primaryColor: Color(0xFF2B2D6E),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      },
    ),
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: Colors.blueAccent,
      onPrimary: Colors.white,
      secondary: Color(0xFF2B2D6E),
      onSecondary: Colors.white,
      error: Colors.red,
      onError: Colors.white,
      surface: Color(0xFF2B2D6E),
      onSurface: Colors.white,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
    ),
  );
}
