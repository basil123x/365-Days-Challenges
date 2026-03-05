import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:music_mood/core/theme/app_colors.dart';
import 'package:music_mood/widgets/InputWidget.dart';

class SongScreen extends StatefulWidget {
  const SongScreen({super.key});

  @override
  State<SongScreen> createState() => _SongScreenState();
}

class _SongScreenState extends State<SongScreen> {
  List songs = [];

  Future getSongs(q) async {
    var request = await Dio().get(
      "https://spotify23.p.rapidapi.com/search/?q=$q&type=multi&offset=0&limit=10&numberOfTopResults=5",
      options: Options(
        headers: {
          'x-rapidapi-host': 'spotify23.p.rapidapi.com',
          'x-rapidapi-key':
              'bb3316f421msh99380a2e95c24ebp1c4780jsn03a4a89b0197',
        },
      ),
    );
    setState(() {
      songs = request.data['tracks']['items'];
    });
  }

  @override
  Widget build(BuildContext context) {
    print(songs);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        margin: EdgeInsets.all(15),
        child: Column(
          children: [
            InputWidget(
              ichanged: (val) {
                setState(() {
                  getSongs(val);
                });
              },
            ),
            Expanded(
              child: Container(
                child: GridView.builder(
                  itemCount: songs.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                  itemBuilder: (context, i) {
                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      color: Colors.white,
                      elevation: 0,
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(
                                image: NetworkImage(
                                  songs[i]['data']['albumOfTrack']['coverArt']['sources'][2]['url'],
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              color: Colors.black45,
                              width: double.maxFinite,
                              height: 50,
                              alignment: Alignment.center,
                              child: Text(
                                songs[i]['data']['albumOfTrack']['name'],
                                style: TextStyle(
                                  fontFamily: GoogleFonts.poppins.toString(),
                                  color: Colors.white,
                                ),
                                maxLines: 2,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
