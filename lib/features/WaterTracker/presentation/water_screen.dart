import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

class WaterTracker extends StatefulWidget {
  const WaterTracker({super.key});

  @override
  State<WaterTracker> createState() => _WaterTrackerState();
}

class _WaterTrackerState extends State<WaterTracker> {
  List<String> isFinished = [];
  List dates = [];

  Future finishWaters() async {
    SharedPreferences prefx = await SharedPreferences.getInstance();
    if (prefx.getStringList("isFinished") != null) {
      var isFinx = prefx.getStringList("isFinished");
      for (var i = 0; i < isFinx!.length; i++) {
        isFinished.add(isFinx[i]);
      }
    } else {
      for (var i = 0; i < 7; i++) {
        isFinished.add('false');
      }
    }

    for (var i = 0; i < 7; i++) {
      dates.add(DateTime.now().add(Duration(days: i)));
    }

    setState(() {});
  }

  @override
  void initState() {
    finishWaters();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print(dates);
    return Scaffold(
      body: Center(
        child: Row(
          children: List.generate(isFinished.length, (i) {
            return GestureDetector(
              onTap: () async {
                SharedPreferences prefx = await SharedPreferences.getInstance();
                setState(() {
                  isFinished[i] = 'true';
                  prefx.setStringList("isFinished", isFinished);
                });
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.water_drop_rounded,
                    size: 50,
                    color: isFinished[i] == 'false'
                        ? Colors.grey.shade300
                        : Colors.lightBlue,
                  ),
                  Text(
                    DateFormat('E').format(dates[i]),
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
