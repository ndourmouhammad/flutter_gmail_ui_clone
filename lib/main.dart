import 'package:flutter/material.dart';
import 'package:flutter_gmail_ui_clone/screens/home_page.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: GmailDarkColors.primary,
        scaffoldBackgroundColor: GmailDarkColors.background,
        canvasColor: GmailDarkColors.background,
        useMaterial3: false,
      ),
      home: const MyHomePage(title: 'Primary'),
    );
  }
}

class GmailDarkColors {
  // Couleurs principales
  static const Color primary = Color(0xFFEA4335); // Rouge Gmail
  static const Color background = Color(0xFF121212);
  static const Color surface = Color(0xFF1E1E1E);
  static const Color card = Color(0xFF242424);

  // Couleurs de texte
  static const Color textPrimary = Color(0xFFE8EAED);
  static const Color textSecondary = Color(0xFF9AA0A6);
  static const Color textDisabled = Color(0xFF5F6368);

  // Couleurs d'interface
  static const Color divider = Color(0xFF3C4043);
  static const Color hover = Color(0xFF2D2E30);
  static const Color selected = Color(0xFF41331C);
  static const Color unread = Color(0xFF202124);

  // Couleurs d'état
  static const Color error = Color(0xFFF28B82);
  static const Color success = Color(0xFF81C995);
  static const Color warning = Color(0xFFFDD663);
  static const Color info = Color(0xFF78D9EC);

  // Couleurs d'accent
  static const Color blue = Color(0xFF8AB4F8);
  static const Color green = Color(0xFF81C995);
  static const Color yellow = Color(0xFFFDD663);
  static const Color red = Color(0xFFF28B82);
}