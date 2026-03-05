import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class AppUtils {
  static void navigateTo(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  static void navigateToReplace(BuildContext context, Widget page) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  Future getMyDecisions() async {
    var response = await Dio().post(
      "https://pos7d.site/Tasks/Day_7/Decisions.php",
      data: {"action": "get_decisions"},
    );
    return response.data;
  }

  Future getMyDecision(tblx, treeKey, treeValue) async {
    var response = await Dio().post(
      "https://pos7d.site/Tasks/Day_7/Decisions.php",
      data: {
        "action": "get_decision",
        'tablex': tblx,
        'treeKey': treeKey,
        'treeValue': treeValue,
      },
    );
    return response.data;
  }
}
