import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_preview/preview.dart';
import 'package:image_preview/preview_data.dart';
import 'package:just_audio/just_audio.dart';
import 'package:memo/core/utils/app_utils.dart';

class MemoScreen extends StatefulWidget {
  const MemoScreen({super.key});

  @override
  State<MemoScreen> createState() => _MemoScreenState();
}

class _MemoScreenState extends State<MemoScreen> {
  List<String> myMemories = [];
  final audio = AudioPlayer();
  List<bool> isPlaying = [];

  Future getMyImages() async {
    myMemories = await AppUtils().getImages();
    isPlaying = List.generate(
      myMemories.length,
      (i) => myMemories[i].endsWith('.m4a') ? false : false,
    );
    setState(() {});
  }

  @override
  void initState() {
    getMyImages();

    super.initState();
  }

  @override
  void dispose() {
    audio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () => getMyImages(),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
          ),
          itemCount: myMemories.length,
          itemBuilder: (context, i) {
            print(isPlaying[i]);
            return GestureDetector(
              onTap: () {
                if (myMemories[i].toString().split('/').last.split('.').last ==
                    'webp') {
                  openPreviewPage(
                    Navigator.of(context),
                    data: PreviewData(
                      type: Type.image,
                      image: ImageData(
                        url:
                            "https://pos7d.site/Tasks/Day_6/Uploads/Items/7/1.webp",
                      ),
                    ),
                  );
                }
              },
              child: Card(
                elevation: 0,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child:
                      myMemories[i]
                              .toString()
                              .split('/')
                              .last
                              .split('.')
                              .last ==
                          'webp'
                      ? Image.network(
                          "https://pos7d.site/Tasks/Day_6/${myMemories[i]}",
                          fit: BoxFit.cover,
                        )
                      : Center(
                          child: IconButton(
                            onPressed: () async {
                              try {
                                // حط اللينك
                                final url =
                                    "https://pos7d.site/Tasks/Day_6/${myMemories[i]}";

                                // جهز الصوت
                                await audio.setUrl(url);

                                if (!isPlaying[i]) {
                                  await audio.play();
                                  setState(() => isPlaying[i] = true);
                                } else {
                                  await audio.pause();
                                  setState(() => isPlaying[i] = false);
                                }
                              } catch (e) {
                                print("Playback error: $e");
                              }
                            },

                            icon: Icon(
                              isPlaying[i] == true
                                  ? Iconsax.pause_circle
                                  : Iconsax.play_circle,
                              size: 40,
                            ),
                          ),
                        ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
