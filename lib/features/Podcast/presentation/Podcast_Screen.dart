import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:just_audio/just_audio.dart';
import 'package:podcasts/core/repositories/podcasts_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class PodcastScreen extends StatefulWidget {
  const PodcastScreen({super.key});

  @override
  State<PodcastScreen> createState() => _PodcastScreenState();
}

class _PodcastScreenState extends State<PodcastScreen> {
  Map podcasts = {};
  String podTitle = "";
  final player = AudioPlayer();

  Future<void> getPodcast() async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now();
    final todayKey = "${today.year}-${today.month}-${today.day}";

    // شوف هل فيه بودكاست محفوظ للنهاردة
    final savedDate = prefs.getString("last_date");
    final savedPodcast = prefs.getString("last_podcast");

    if (savedDate == todayKey && savedPodcast != null) {
      // لو هو نفس اليوم → رجع البودكاست المخزن
      podcasts = jsonDecode(savedPodcast);
      setState(() {
        podTitle = podcasts['episodes'][0]['title'];
      });
      await player.setUrl(podcasts['episodes'][0]['enclosureUrl'].toString());
      setState(() {});
    } else {
      // يوم جديد → هات بودكاست جديد
      podcasts = await PodcastsRepository().getPodcasts();
      setState(() {
        podTitle = podcasts['episodes'][0]['title'];
      });
      await player.setUrl(podcasts['episodes'][0]['enclosureUrl'].toString());

      // خزنه مع تاريخ النهاردة
      await prefs.setString("last_date", todayKey);
      await prefs.setString("last_podcast", jsonEncode(podcasts));
      setState(() {});
    }

    await player.play();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getPodcast();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  podTitle,
                  style: TextStyle(fontSize: 25),
                  textAlign: TextAlign.center,
                ),
              ),
              IconButton(
                onPressed: () {
                  if (player.playing) {
                    player.stop();
                  } else {
                    player.play();
                  }
                  setState(() {});
                },
                icon: Icon(
                  player.playing ? Iconsax.pause_circle : Iconsax.play_circle,
                  size: 100,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(onPressed: () {}, icon: Icon(Iconsax.share, size: 40)),
              IconButton(
                onPressed: () {},
                icon: Icon(Iconsax.bookmark, size: 40),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
