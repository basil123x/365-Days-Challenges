import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wallet/core/theme/app_colors.dart';
import 'package:wallet/features/AnalyticsScreen/presentation/Podcast_Screen.dart';
import 'package:wallet/features/Wallet/presentation/Wallet_Screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;
  PageController pageController = PageController();
  int myBudget = 0;

  Future getMyBudget() async {
    SharedPreferences prefx = await SharedPreferences.getInstance();
    myBudget = int.parse(prefx.getString("MyBudget") ?? "0");
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    getMyBudget();
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text("محفظتي", style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.primaryColor,
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text("$myBudget QAR", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: PageView(
        controller: pageController,
        onPageChanged: (val) {
          setState(() {
            currentIndex = val;
          });
        },
        children: [WalletScreen(), AnalyticsScreen()],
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
              Iconsax.wallet_1,
              color: currentIndex == 0 ? Colors.black : Colors.white,
            ),
            label: "محفظتي",
          ),
          NavigationDestination(
            icon: Icon(
              Iconsax.chart_1,
              color: currentIndex == 1 ? Colors.black : Colors.white,
            ),
            label: "إحصائيات",
          ),
        ],
      ),
    );
  }
}
