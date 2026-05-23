import 'package:flutter/material.dart';
import 'repo.dart';

abstract class AppStyle {
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: StyleRepo.green,
      scaffoldBackgroundColor: StyleRepo.white,

      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: StyleRepo.h1,
          fontWeight: FontWeight.bold,
          color: StyleRepo.white,
        ),

        titleMedium: TextStyle(
          fontSize: StyleRepo.h2,
          fontWeight: FontWeight.bold,
          color: StyleRepo.darkBlue,
        ),

        bodyMedium: TextStyle(
          fontSize: StyleRepo.body,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
          height: 1.6,
        ),

        labelMedium: TextStyle(
          fontSize: StyleRepo.caption,
          fontWeight: FontWeight.w600,
          color: StyleRepo.grey,
        ),
      ),

      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        selectedItemColor: StyleRepo.green,
        unselectedItemColor: StyleRepo.black,
      ),
    );
  }
}
