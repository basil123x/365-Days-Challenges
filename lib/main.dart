import 'package:dailyinminute/features/home/presentation/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DailyInMinute',
      theme: ThemeData(textTheme: GoogleFonts.ubuntuTextTheme()),

      home: MainScreen(),
    );
  }
}
