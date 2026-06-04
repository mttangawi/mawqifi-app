import 'package:flutter/material.dart';
import 'screens/home_default_screen.dart'; // هذا هو ملف شاشة الترحيب الخاص بك

void main() {
  runApp(const MawqifiApp());
}

class MawqifiApp extends StatelessWidget {
  const MawqifiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mawqifi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // اللون الأخضر الأساسي للمشروع
        primaryColor: const Color(0xFF1E5128),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
        ),
        // تعريف الخط بشكل عام
        fontFamily: 'Arial',
      ),
      // نقطة الانطلاق هي شاشة الترحيب
      home: const HomeDefaultScreen(),
    );
  }
}