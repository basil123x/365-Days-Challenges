import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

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

  static void pickPhoto(source, setState) async {
    XFile? pickx = await ImagePicker().pickImage(source: source);
    if (pickx != null) {
      AppUtils().getImagesId(pickx.path);
      setState(() {});
    }
  }

  Future getImagesId(filePath) async {
    final response = await Dio().get(
      "https://pos7d.site/Tasks/Day_6/Glob.php?k=${DateTime.now().millisecondsSinceEpoch}&getGlobal=getGlobal",
    );
    int itemId = int.parse(response.data.toString()) + 1;
    print(itemId);
    await AppUtils().uploadOne(filePath, itemId.toString());
  }

  Future<List<String>> getImages() async {
    final formData = FormData.fromMap({
      "getImages": "getImages",
      "k": DateTime.now().millisecondsSinceEpoch,
    });

    final response = await Dio().post(
      "https://pos7d.site/Tasks/Day_6/Glob.php",
      data: formData,
    );

    // لازم نعمل casting
    final List<dynamic> data = response.data['images'];
    return data.map((e) => e.toString()).toList();
  }

  Future uploadOne(String filePath, String itemId) async {
    final formData = FormData.fromMap({
      "file": await MultipartFile.fromFile(
        filePath,
        filename: filePath.split('/').last,
      ),
      "itemId": itemId,
    });

    final response = await Dio().post(
      "https://pos7d.site/Tasks/Day_6/Upload.php",
      data: formData,
    );

    print(response.data);
  }
}
