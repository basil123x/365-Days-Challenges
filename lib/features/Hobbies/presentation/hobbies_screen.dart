import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hobby_explorer/core/utils/app_utils.dart';
import 'package:hobby_explorer/features/Hobbies_View/presentation/hobbies_View_screen.dart';
import 'package:hobby_explorer/widgets/InputWidget.dart';

class HobbiesScreen extends StatefulWidget {
  const HobbiesScreen({super.key});

  @override
  State<HobbiesScreen> createState() => _HobbiesScreenState();
}

class _HobbiesScreenState extends State<HobbiesScreen> {
  List hobbies = [];

  Future loadHobbies() async {
    final String response = await rootBundle.loadString('assets/hobbies.json');
    final data = json.decode(response);
    hobbies = data;
    setState(() {});
  }

  @override
  void initState() {
    loadHobbies();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(14),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemCount: hobbies.length,
        itemBuilder: (context, i) {
          return GestureDetector(
            onTap: () {
              AppUtils.navigateToReplace(
                context,
                HobbiesViewScreen(hobby: hobbies[i]['name']),
              );
            },
            child: Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      child: Image.asset(
                        "assets/icons/${i + 1}.png",
                        width: 80,
                        errorBuilder: (context, error, stackTrace) {
                          return Image.network(
                            "https://cdn-icons-png.flaticon.com/512/753/753345.png",
                            width: 80,
                          );
                        },
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(bottom: 20),
                    child: Text(
                      hobbies[i]['name'],
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
