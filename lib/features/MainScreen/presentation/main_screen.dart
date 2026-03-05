import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:seven_days/core/theme/app_colors.dart';
import 'package:seven_days/features/Challenge/presentation/Challenge_Screen.dart';
import 'package:seven_days/features/Progress/presentation/progress_screen.dart';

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
        title: Text("تحدي سبع أيام", style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.primaryColor,
      ),
      body: PageView(
        controller: pageController,
        onPageChanged: (val) {
          setState(() {
            currentIndex = val;
          });
        },
        children: [ChallengeScreen(), ProgressScreen()],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppColors.secondaryColor,
        labelTextStyle: WidgetStatePropertyAll(TextStyle(color: Colors.white)),
        selectedIndex: currentIndex,
        onDestinationSelected: (val) {
          setState(() {
            currentIndex = val;
          });
          pageController.animateToPage(
            currentIndex,
            duration: Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        },
        destinations: [
          NavigationDestination(
            icon: Icon(
              Iconsax.medal,
              color: currentIndex == 0 ? Colors.black : Colors.white,
            ),
            label: "تحدي اليوم",
          ),
          NavigationDestination(
            icon: Icon(
              Iconsax.activity,
              color: currentIndex == 1 ? Colors.black : Colors.white,
            ),
            label: "تقدمي",
          ),
        ],
      ),
    );
  }
}
