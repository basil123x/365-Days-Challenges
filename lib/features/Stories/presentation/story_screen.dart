import 'package:flutter/material.dart';
import 'package:stories/core/repositories/stories_repository.dart';

class StoryScreen extends StatefulWidget {
  const StoryScreen({super.key});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> {
  Map story = {};

  Future getStories() async {
    story = await StoriesRepository().getStories();
    setState(() {});
  }

  @override
  void initState() {
    getStories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            story['title'] ?? "",
            style: TextStyle(fontSize: 40),
            textAlign: TextAlign.center,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Card(
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: Text(story['story'] ?? "", textAlign: TextAlign.center),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
