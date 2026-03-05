import 'package:memo/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:memo/features/Memo/presentation/memo_screen.dart';
import 'package:memo/widgets/ButtonWidget.dart';
import 'package:memo/widgets/MemoOptions.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;
  PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text("ذكرياتي", style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.primaryColor,
      ),
      body: MemoScreen(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: GestureDetector(
        onTap: () {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return MemoOptions();
            },
          );
        },
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 10),
          height: 50,
          child: ButtonWidget(btnText: "سجل ذكرياتك الأن"),
        ),
      ),
    );
  }
}
