import 'dart:io';

import 'package:camera_translator/widgets/ButtonWidget.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class CameraTranslator extends StatefulWidget {
  const CameraTranslator({super.key});

  @override
  State<CameraTranslator> createState() => _CameraTranslatorState();
}

class _CameraTranslatorState extends State<CameraTranslator> {
  XFile? imagePath;
  List blocksList = [];
  Future pickPhotoAndTranslate() async {
    imagePath = await ImagePicker().pickImage(source: ImageSource.camera);
    if (imagePath != null) {
      final RecognizedText recognizedText = await TextRecognizer().processImage(
        InputImage.fromFile(File(imagePath!.path)),
      );
      for (var blocks in recognizedText.blocks) {
        setState(() {
          blocksList.add(blocks.text);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 30),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              width: double.maxFinite,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(15),
                image: imagePath != null
                    ? DecorationImage(
                        image: FileImage(File(imagePath!.path)),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
            ),
            SizedBox(height: 20),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: GestureDetector(
                onTap: () {
                  pickPhotoAndTranslate();
                },
                child: ButtonWidget(btnText: "إلتقط صورة للترجمة الفورية"),
              ),
            ),
            Expanded(
              child: Container(
                child: SingleChildScrollView(
                  child: Column(
                    children: List.generate(blocksList.length, (i) {
                      return Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        child: ListTile(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(10),
                          ),
                          tileColor: Colors.grey.shade200,
                          leading: Icon(Icons.translate_rounded),
                          title: Text(blocksList[i], maxLines: 1),
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ap-south-1
