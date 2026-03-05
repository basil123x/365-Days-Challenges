import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:auto_drawing/widgets/ButtonWidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:saver_gallery/saver_gallery.dart';
import 'package:signature/signature.dart';

class DrawingScreen extends StatefulWidget {
  const DrawingScreen({super.key});

  @override
  State<DrawingScreen> createState() => _DrawingScreenState();
}

class _DrawingScreenState extends State<DrawingScreen> {
  List drawing_words = [];
  String drword = "";
  bool isDrawing = false;
  int seconds = 60;
  Timer? timerx;
  SignatureController signController = SignatureController(
    penStrokeWidth: 3,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );
  Uint8List? data;
  String? filePathx;

  Future getDrawings() async {
    var response = await rootBundle.loadString('assets/random_drawsx.json');
    var result = jsonDecode(response);
    drawing_words = result;
    int rndx = Random().nextInt(drawing_words.length);
    drword = drawing_words[rndx]['idea'];

    setState(() {});
  }

  Future exportImage() async {
    data = await signController.toPngBytes();
    setState(() {});
  }

  Future saveTempFile() async {
    final directory = await getTemporaryDirectory();
    final filePath =
        '${directory.path}/drawing_${DateTime.now().millisecondsSinceEpoch}.png';
    final file = File(filePath);
    await file.writeAsBytes(data!);
    filePathx = file.path;
    setState(() {});
  }

  Future<void> saveToGallery() async {
    await SaverGallery.saveImage(
      data!,
      fileName: "drawing_${DateTime.now().millisecondsSinceEpoch}.png",
      skipIfExists: true,
    );
  }

  @override
  void initState() {
    getDrawings();
    timerx = Timer.periodic(Duration(seconds: 1), (Timer timer) {
      timerx = timer;
      if (seconds == 0) {
        timer.cancel();
        setState(() {});
      } else {
        seconds--;
        setState(() {});
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: isDrawing
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(seconds.toString(), style: TextStyle(fontSize: 30)),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      width: double.maxFinite,
                      height: 200,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(10),
                        child: Signature(
                          dynamicPressureSupported: true,
                          controller: signController,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: Visibility(
                        visible: seconds == 0 ? true : false,
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 10),
                          width: double.maxFinite,
                          height: 200,
                          color: Colors.black12,
                        ),
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () async {
                    await exportImage();
                    await saveTempFile();
                    await saveToGallery();
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    child: ButtonWidget(btnText: "حفظ الرسمة"),
                  ),
                ),
              ],
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  drword,
                  style: TextStyle(fontSize: 30),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          getDrawings();
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 10),
                          child: ButtonWidget(btnText: "توليد رسمة جديدة"),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isDrawing = true;
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 10),
                          child: ButtonWidget(btnText: "إبدأ رسمة اليوم"),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}
