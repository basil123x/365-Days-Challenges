import 'package:books/core/theme/app_colors.dart';
import 'package:books/features/Books/presentation/Book_Webview.dart';
import 'package:books/widgets/ButtonWidget.dart';
import 'package:flutter/material.dart';

class BookPreview extends StatefulWidget {
  final Map<String, dynamic> bookInfo;
  const BookPreview({super.key, required this.bookInfo});

  @override
  State<BookPreview> createState() => _BookPreviewState();
}

class _BookPreviewState extends State<BookPreview> {
  bool isPageView = false;
  String pageView = '';
  String bookStatus = "";
  String price = "";

  @override
  Widget build(BuildContext context) {
    switch (widget.bookInfo['saleInfo']['saleability']) {
      case "FOR_SALE":
        bookStatus = "Buy Now";
        price =
            "${widget.bookInfo['saleInfo']['retailPrice']['amount']} ${widget.bookInfo['saleInfo']['retailPrice']['currencyCode']} ";
      case "NOT_FOR_SALE":
        bookStatus = "No Available";
        price = "";
      case "FREE":
        bookStatus = "Read Now";
        price = "";
        break;
      default:
    }
    return isPageView
        ? BookWebview(pageView: pageView)
        : Container(
            margin: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          width: 200,
                          height: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                              image: NetworkImage(
                                widget
                                    .bookInfo['volumeInfo']['imageLinks']['extraLarge'],
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 180,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      widget.bookInfo['volumeInfo']['title'] ??
                                          "",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 25,
                                      ),
                                      maxLines: 2,
                                    ),

                                    Text(
                                      widget.bookInfo['volumeInfo']['subtitle'] ??
                                          "",
                                      maxLines: 2,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 6),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      switch (widget
                                          .bookInfo['saleInfo']['saleability']) {
                                        case "FOR_SALE":
                                          isPageView = true;
                                          pageView = widget
                                              .bookInfo['accessInfo']['webReaderLink'];

                                        case "NOT_FOR_SALE":
                                          isPageView = false;
                                          pageView = "No Available";
                                        case "FREE":
                                          isPageView = true;
                                          pageView = widget
                                              .bookInfo['accessInfo']['webReaderLink'];

                                          break;
                                        default:
                                      }
                                    });
                                  },
                                  child: ButtonWidget(
                                    btnText:
                                        "$bookStatus ${price.isEmpty ? "" : "\n$price"}",
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 8),
                Divider(color: AppColors.primaryColor),
                SizedBox(height: 8),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Book Description",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          widget.bookInfo['volumeInfo']['description'] ??
                              "No Description Found",
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
  }
}
