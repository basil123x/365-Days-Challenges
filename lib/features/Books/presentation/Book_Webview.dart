import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class BookWebview extends StatefulWidget {
  final String pageView;
  const BookWebview({super.key, required this.pageView});

  @override
  State<BookWebview> createState() => _BookWebviewState();
}

class _BookWebviewState extends State<BookWebview> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..loadRequest(Uri.parse(widget.pageView))
      ..setJavaScriptMode(JavaScriptMode.unrestricted);
  }

  @override
  Widget build(BuildContext context) {
    return WebViewWidget(controller: _controller);
  }
}
