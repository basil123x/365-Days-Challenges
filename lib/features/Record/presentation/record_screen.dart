import 'dart:io';

import 'package:dailyinminute/core/repositories/notes_repository.dart';
import 'package:dailyinminute/core/theme/app_colors.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class RecordScreen extends StatefulWidget {
  const RecordScreen({super.key});

  @override
  State<RecordScreen> createState() => _RecordScreenState();
}

class _RecordScreenState extends State<RecordScreen> {
  final record = AudioRecorder();
  bool isRecording = false;
  String filePath = "";
  String transcriptText = "";
  List notes = [];

  Future<void> recordMyVoice() async {
    try {
      // تأكد من صلاحية المايكروفون
      if (!await record.hasPermission()) {
        print("Microphone permission denied");
        return;
      }

      // الحصول على مجلد تخزين خارجي مناسب للتطبيق
      final directory = await getExternalStorageDirectory();
      if (directory == null) {
        print("Cannot access external storage");
        return;
      }

      final file = File('${directory.path}/myFile.m4a');
      setState(() {
        filePath = file.path;
      });

      // ابدأ التسجيل
      await record.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc, // أو pcm16bits حسب احتياجك
          bitRate: 128000,
          sampleRate: 44100,
        ),
        path: filePath,
      );

      setState(() {
        isRecording = true;
      });

      print('Recording started: $filePath');
    } catch (e) {
      print("Error starting recording: $e");
    }
  }

  Future<void> transcribeAudio(String filePath) async {
    final dio = Dio();

    const elevenLabsApiKey =
        "sk_0c2734b82df0c1ca75e0d6bfd79f3946fabc1f82dc7666b3";
    const elevenLabsUrl = "https://api.elevenlabs.io/v1/speech-to-text";

    try {
      FormData formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(filePath, filename: 'audio.m4a'),
        'model_id': 'scribe_v1',
        'language_code': 'ar',
      });

      final response = await dio.post(
        elevenLabsUrl,
        data: formData,
        options: Options(
          headers: {
            'xi-api-key': elevenLabsApiKey,
            'Content-Type': 'multipart/form-data',
          },
        ),
      );

      transcriptText = response.data['text'];
      NotesRepository().addNotes(transcriptText);
      setState(() {});
    } catch (e) {
      print("Error during transcription: $e");
    }
  }

  // لتوقيف التسجيل
  Future<void> stopRecording() async {
    await record.stop();
    transcribeAudio(filePath);
    getNotesx();
    setState(() {
      isRecording = false;
    });
    print('Recording stopped');
  }

  @override
  void dispose() {
    record.dispose();
    super.dispose();
  }

  Future getNotesx() async {
    notes = await NotesRepository().getNotes();
    setState(() {});
  }

  @override
  void initState() {
    getNotesx();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              // الجزء الثابت: المايكروفون
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: GestureDetector(
                  onTap: isRecording ? stopRecording : recordMyVoice,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: isRecording ? Colors.red : Colors.white,
                    ),
                    width: 60,
                    height: 60,
                    child: Icon(
                      isRecording ? Iconsax.record_circle5 : Iconsax.microphone,
                      color: isRecording
                          ? Colors.white
                          : AppColors.primaryColor,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),

              // الجزء المتحرك: القائمة
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: List.generate(notes.length, (i) {
                      return Container(
                        margin: EdgeInsets.all(10),
                        child: ListTile(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(10),
                          ),
                          tileColor: Colors.white,
                          leading: Icon(Iconsax.note),
                          title: Text(notes[i]['note']),
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
