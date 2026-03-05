import 'dart:math';

import 'package:flutter/material.dart';
import 'package:quotes/core/repositories/stories_repository.dart';

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  List quote = [];
  String Quote = "";

  Future getQuote() async {
    quote = await QuotesRepository().getQuote();
    int rnd = Random().nextInt(quote.length);
    Quote = quote[rnd]['q'];
    setState(() {});
  }

  @override
  void initState() {
    getQuote();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            Quote,
            style: TextStyle(fontSize: 30),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
