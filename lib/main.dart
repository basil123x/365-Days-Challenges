import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'features/home/presentation/main_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz',
      theme: ThemeData(
        textTheme: GoogleFonts.tajawalTextTheme(Theme.of(context).textTheme),
      ),
      home: MainScreen(),
    );
  }
}


// AIzaSyChbUxHiEA-1H9I-U45LiRkZzvmG1SBZ-A
// https://youtube.googleapis.com/youtube/v3/search?part=snippet&q=%D8%B7%D8%A8%D8%AE&key=AIzaSyChbUxHiEA-1H9I-U45LiRkZzvmG1SBZ-A