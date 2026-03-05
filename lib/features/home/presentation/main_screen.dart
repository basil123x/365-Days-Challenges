import 'package:dailyinminute/core/theme/app_colors.dart';
import 'package:dailyinminute/features/Record/presentation/record_screen.dart';
import 'package:dailyinminute/features/Reports/presentation/Reports_Screen.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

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
        title: Text(
          "Your Daily in Minute",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: AppColors.primaryColor,
      ),
      body: PageView(
        controller: pageController,
        onPageChanged: (val) {
          setState(() {
            currentIndex = val;
          });
        },
        children: [RecordScreen(), ReportsScreen()],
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
              Iconsax.record_circle,
              color: currentIndex == 0 ? Colors.black : Colors.white,
            ),
            label: "Record",
          ),
          NavigationDestination(
            icon: Icon(
              Iconsax.receipt_text,
              color: currentIndex == 1 ? Colors.black : Colors.white,
            ),
            label: "Reports",
          ),
        ],
      ),
    );
  }
}
