import 'package:books/core/repositories/Books_Repository.dart';
import 'package:books/features/Books/presentation/Book_Preview.dart';
import 'package:books/widgets/InputWidget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({super.key});

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
  List myBooks = [];
  Map<String, dynamic> myBookInfo = {};
  bool isInfo = false;

  Future getMyBooks(search) async {
    myBooks = await BooksRepository().getBooks(search);
    setState(() {});
  }

  Future getBookInfo(infoUrl) async {
    isInfo = true;
    myBookInfo = await BooksRepository().getBookInfo(infoUrl);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return isInfo
        ? Stack(
            children: [
              BookPreview(bookInfo: myBookInfo),
              Positioned(
                bottom: 10,
                left: 10,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isInfo = false;
                    });
                  },
                  child: Container(
                    child: Icon(Iconsax.arrow_circle_left, size: 40),
                  ),
                ),
              ),
            ],
          )
        : Container(
            margin: EdgeInsets.all(20),
            child: Column(
              children: [
                InputWidget(
                  ichanged: (val) {
                    setState(() {
                      getMyBooks(val);
                    });
                  },
                  iprefix: Icon(Iconsax.search_normal_1),
                ),
                myBooks.isEmpty
                    ? Expanded(
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Iconsax.search_favorite, size: 100),
                              SizedBox(height: 20),
                              Text(
                                "You can Search to Find Your Books",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : Expanded(
                        child: Container(
                          margin: EdgeInsets.symmetric(vertical: 20),
                          child: GridView.builder(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                ),
                            itemCount: myBooks.length,
                            itemBuilder: (context, i) {
                              print(myBooks[i]['volumeInfo']['imageLinks']);
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    getBookInfo(myBooks[i]['selfLink']);
                                  });
                                },
                                child: Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  color: Colors.white,
                                  elevation: 0,
                                  child: Stack(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          image: DecorationImage(
                                            image: NetworkImage(
                                              myBooks[i]['volumeInfo']['imageLinks'] !=
                                                      null
                                                  ? myBooks[i]['volumeInfo']['imageLinks']['thumbnail']
                                                  : "https://img.freepik.com/free-vector/flat-design-no-photo-sign_23-2149257867.jpg",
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
                                            myBooks[i]['volumeInfo']['title'] ??
                                                "No Title",
                                            style: TextStyle(
                                              fontFamily: GoogleFonts.poppins
                                                  .toString(),
                                              color: Colors.white,
                                            ),
                                            maxLines: 2,
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
              ],
            ),
          );
  }
}
