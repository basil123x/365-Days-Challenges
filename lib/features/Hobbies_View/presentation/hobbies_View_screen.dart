import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hobby_explorer/core/theme/app_colors.dart';
import 'package:hobby_explorer/core/utils/app_utils.dart';
import 'package:hobby_explorer/features/home/presentation/main_screen.dart';
import 'package:hobby_explorer/widgets/InputWidget.dart';

class HobbiesViewScreen extends StatefulWidget {
  final String? hobby;
  const HobbiesViewScreen({super.key, this.hobby});

  @override
  State<HobbiesViewScreen> createState() => _HobbiesViewScreenState();
}

class _HobbiesViewScreenState extends State<HobbiesViewScreen> {
  Map hobbies = {};

  Future loadHobbies() async {
    var response = await Dio().get(
      "https://youtube.googleapis.com/youtube/v3/search?part=snippet&q=${widget.hobby}&key=AIzaSyChbUxHiEA-1H9I-U45LiRkZzvmG1SBZ-A",
    );
    hobbies = response.data;
    setState(() {});
  }

  @override
  void initState() {
    loadHobbies();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(
          "تفضل ها هي هوايتك: ${widget.hobby}",
          style: TextStyle(fontSize: 23),
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            AppUtils.navigateToReplace(context, MainScreen());
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: hobbies['items'] == null
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: EdgeInsets.all(14),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                itemCount: hobbies['items']?.length ?? 0,
                itemBuilder: (context, i) {
                  return GestureDetector(
                    onTap: () {
                      print(hobbies['items'][i]['id']['videoId']);
                    },
                    child: Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Stack(
                        children: [
                          Column(
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    hobbies['items'][i]['snippet']['thumbnails']['high']['url'],
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              color: Colors.white,
                              width: double.maxFinite,
                              child: Text(
                                hobbies['items'][i]['snippet']['title'],
                                maxLines: 1,
                                textAlign: TextAlign.end,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
