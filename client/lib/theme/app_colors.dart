import 'package:flutter/material.dart';

// Цветовые константы для светлой и темной тем
class AppColors {
  // Светлая тема
  static const Color lightBackground = Color(0xFFFFFFFF); // Белый
  static const Color lightText = Color(0xFF000000); // Черный
  static const Color lightDarkRed = Color(0xFF8C0707); // Темно-красный
  static const Color lightRed = Color(0xFFE21021); // Основной красный
  static const Color lightLiteRed = Color(0xFFEB4B4B); // Ярко-красный
  static const Color lightAccent = Color(0xFFFFD700); // Золотой акцент
  static const Color lightDarkGrey = Color(0x7A6D6C6C); // Темно-серый
  static const Color lightGrey = Color(0x79BDBCBC); // Светло-серый

  // Темная тема
  static const Color darkBackground = Color(0xFF1B1B1B); // Темный фон
  static const Color darkText = Color(0xFFFFFFFF); // Белый текст
  static const Color darkDarkRed = Color(0xFF8C0707); // Темно-красный
  static const Color darkRed = Color(0xFFE21021); // Основной красный
  static const Color darkLiteRed = Color(0xFFEB4B4B); // Ярко-красный
  static const Color darkAccent = Color(0xFF011AA8); // Синий акцент
  static const Color darkDarkGrey = Color(0x7A6D6C6C); // Темно-серый
  static const Color darkGrey = Color(0x79BDBCBC); // Светло-серый

  // Методы для получения цветов в зависимости от темы
  static Color getBackground(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? darkBackground
          : lightBackground;

  static Color getText(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? darkText : lightText;

  static Color getDarkRed(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? darkDarkRed
          : lightDarkRed;

  static Color getRed(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? darkRed : lightRed;

  static Color getLiteRed(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? darkLiteRed
          : lightLiteRed;

  static Color getAccent(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? darkAccent
          : lightAccent;

  static Color getDarkGrey(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? darkDarkGrey
          : lightDarkGrey;

  static Color getGrey(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? darkGrey : lightGrey;
}
