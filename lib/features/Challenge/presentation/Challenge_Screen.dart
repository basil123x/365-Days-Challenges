import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:seven_days/core/repositories/challenge_repository.dart';

class ChallengeScreen extends StatefulWidget {
  const ChallengeScreen({super.key});

  @override
  State<ChallengeScreen> createState() => _ChallengeScreenState();
}

class _ChallengeScreenState extends State<ChallengeScreen> {
  List challenge = [];
  String? achieved;
  List<bool> myAchievements = [true, false, true, false, false, true, false];

  Future getChallenges() async {
    final startDate = DateTime(2025, 8, 17);
    final today = DateTime.now();
    final diff = today.difference(startDate).inDays;
    final challengeIndex = diff;
    final id = challengeIndex + 1;
    challenge = await ChallengeRepository().getChallenge(setState, id);
    setState(() {});
  }

  Future getAchieved() async {
    achieved = await FlutterSecureStorage().read(key: "achieved");
    setState(() {});
  }

  // Future<void> saveAchievements(List<bool> achievements) async {
  //   String value = achievements.map((e) => e ? '1' : '0').join();
  //   await FlutterSecureStorage().write(key: 'achievements', value: value);
  // }

  Future<void> loadAchievements() async {
    final storage = FlutterSecureStorage();
    final value = await storage.read(key: 'achievements');
    if (value != null && value.length == 7) {
      myAchievements = value.split('').map((e) => e == '1').toList();
    } else {
      myAchievements = List.filled(7, false); // لو مفيش حاجة محفوظة
    }
    setState(() {});
  }

  @override
  void initState() {
    getChallenges();
    loadAchievements();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    getAchieved();
    return Stack(
      children: [
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                challenge.isNotEmpty ? challenge[0]['Challenge'] : "",
                style: TextStyle(fontSize: 35),
              ),
              SizedBox(height: 30),
              InkWell(
                onTap: () async {
                  // final startDate = DateTime(2025, 8, 17);
                  // final today = DateTime.now();
                  // final diff = today.difference(startDate).inDays;
                  // final storage = FlutterSecureStorage();
                  // myAchievements[diff] = true;
                  // String value = myAchievements
                  //     .map((e) => e ? '1' : '0')
                  //     .join();
                  // await storage.write(key: 'achievements', value: value);
                  // await storage.write(key: 'achieved', value: 'true');

                  setState(() {});
                },
                child: Container(
                  width: 200,
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    "Achieve",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
        Visibility(
          visible: achieved != 'true' ? false : true,
          child: Container(
            width: double.maxFinite,
            height: double.maxFinite,
            color: Colors.black45,
          ),
        ),
      ],
    );
  }
}
