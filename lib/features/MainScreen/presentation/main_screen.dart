import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:podcasts/core/theme/app_colors.dart';
import 'package:podcasts/features/Podcast/presentation/Podcast_Screen.dart';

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
        title: Text("بودكاست اليوم", style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.primaryColor,
      ),
      body: PageView(
        controller: pageController,
        onPageChanged: (val) {
          setState(() {
            currentIndex = val;
          });
        },
        children: [PodcastScreen()],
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
              Iconsax.audio_square,
              color: currentIndex == 0 ? Colors.black : Colors.white,
            ),
            label: "بودكاست اليوم",
          ),
          NavigationDestination(
            icon: Icon(
              Iconsax.heart,
              color: currentIndex == 1 ? Colors.black : Colors.white,
            ),
            label: "مفضلتي",
          ),
        ],
      ),
    );
  }
}
