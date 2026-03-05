import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:iconsax/iconsax.dart';
import 'package:seven_days/core/theme/app_colors.dart';
import 'package:seven_days/features/Challenge/presentation/Challenge_Screen.dart';
import 'package:intl/intl.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  int currentIndex = 0;
  PageController pageController = PageController();
  List days = [];
  List<bool> myAchievements = [false, false, false, false, false, false, false];

  Future getDaysofToday() async {
    days.clear();
    for (var i = 0; i < 7; i++) {
      days.add(DateFormat('E').format(DateTime.now().add(Duration(days: i))));
    }
    setState(() {});
  }

  Future loadAchievements() async {
    FlutterSecureStorage().read(key: 'achievements').then((val) {
      String value = val!;
      myAchievements = value.split('').map((e) => e == '1').toList();
      setState(() {});
    });
  }

  @override
  void initState() {
    super.initState();
    getDaysofToday();
    loadAchievements();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(days.length, (i) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                myAchievements[i] == true
                    ? Icons.star_rounded
                    : Icons.star_border_rounded,
                size: 45,
                color: myAchievements[i] == true ? Colors.yellow : Colors.black,
              ),
              Text(days[i], style: TextStyle(fontSize: 20)),
            ],
          );
        }),
      ),
    );
  }
}
