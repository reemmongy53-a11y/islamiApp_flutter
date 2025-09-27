import 'package:flutter/material.dart';
import 'package:islami_app/core/AppColor.dart';

class AppThemes {
  static var darkTheme = ThemeData(
    colorScheme: ColorScheme.dark(primary: AppColor.Gold),
    appBarTheme: AppBarTheme(
      color: Colors.black,
      titleTextStyle: TextStyle(
        color: AppColor.Gold,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColor.Gold),
    ),
    textTheme: TextTheme(
      titleMedium: TextStyle(
        color: AppColor.White,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      titleSmall: TextStyle(
        color: AppColor.White,
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: TextStyle(
        color: AppColor.Gold,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: TextStyle(
        color: AppColor.Gold,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      bodyMedium: TextStyle(
        color: AppColor.White,
        fontSize: 36,
        fontWeight: FontWeight.bold,
      ),
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColor.Gold,
      selectedIconTheme: IconThemeData(color: Colors.white, size: 36),
      selectedLabelStyle: TextStyle(color: AppColor.White),
      unselectedIconTheme: IconThemeData(color: Colors.black, size: 24),
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.black,
    ),
    scaffoldBackgroundColor: Colors.transparent,
  );
}
