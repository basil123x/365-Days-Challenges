import 'dart:io';

import 'package:external_path/external_path.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import 'package:memo/core/utils/app_utils.dart';
import 'package:record/record.dart';

class MemoOptions extends StatefulWidget {
  const MemoOptions({super.key});

  @override
  State<MemoOptions> createState() => _MemoOptionsState();
}

class _MemoOptionsState extends State<MemoOptions> {
  late final AudioRecorder _recorder; // ✅ نفس الـ instance
  String filePath = "";
  bool isRecording = false;

  @override
  void initState() {
    super.initState();
    _recorder = AudioRecorder();
  }

  @override
  void dispose() {
    // نقفل التسجيل لو لسه شغال
    _recorder.dispose();
    super.dispose();
  }

  Future<String?> _getDownloadsPath() async {
    const fallback = '/storage/emulated/0/Download';
    final dir = Directory(fallback);
    if (await dir.exists()) return dir.path;
    return null;
  }

  Future<void> recordMyVoice() async {
    try {
      final hasMic = await _recorder.hasPermission();
      if (!hasMic) {
        print("Microphone permission denied");
        return;
      }
      final downloadsPath = await _getDownloadsPath();
      if (downloadsPath == null) {
        print("Downloads folder not found or inaccessible");
        return;
      }
      final ts = DateTime.now().millisecondsSinceEpoch;
      final path = '$downloadsPath/memo_$ts.m4a';
      await _recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,
          bitRate: 128000,
          sampleRate: 44100,
        ),
        path: path,
      );
      setState(() {
        filePath = path;
        isRecording = true;
      });
      print('Recording started: $filePath');
    } catch (e) {
      print("Error starting recording: $e");
    }
  }

  Future<void> stopRecording() async {
    try {
      // لازم على نفس الـ instance
      final path = await _recorder.stop(); // بيرجع المسار النهائي
      setState(() {
        isRecording = false;
        if (path != null) filePath = path;
      });

      // فحص سريع: الملف ليه حجم > 0؟
      if (path != null) {
        final f = File(path);
        final len = await f.length();
        print('Recording stopped. File: $path, size: $len bytes');
        AppUtils().getImagesId(filePath);
        if (len == 0) {
          print(
            '⚠️ الملف صفر بايت: على الأرجح مشكلة صلاحيات أو توقف غير سليم.',
          );
        }
      } else {
        print('⚠️ stop() رجعت null');
      }

      if (mounted) Navigator.pop(context);
    } catch (e) {
      print("Error stopping recording: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 20),
          Text(
            "إختر أداة لحفظ ذكرياتك",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () {
                    AppUtils.pickPhoto(ImageSource.camera, setState);
                  },
                  child: Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.black12,
                        child: Icon(
                          Iconsax.camera,
                          color: Colors.black,
                          size: 18,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "الكاميرا",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),

                GestureDetector(
                  onTap: () {
                    AppUtils.pickPhoto(ImageSource.gallery, setState);
                  },
                  child: Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.black12,
                        child: Icon(
                          Iconsax.gallery,
                          color: Colors.black,
                          size: 18,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "المعرض",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),

                GestureDetector(
                  onTap: () {
                    if (isRecording == true) {
                      stopRecording();
                    } else {
                      recordMyVoice();
                    }
                  },
                  child: Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.black12,
                        child: Icon(
                          isRecording ? Iconsax.pause : Iconsax.voice_square,
                          color: Colors.black,
                          size: 18,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "الصوت",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
