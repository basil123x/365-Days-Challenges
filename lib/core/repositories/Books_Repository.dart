import 'package:books/core/utils/network.dart';

class BooksRepository {
  Future getBooks(search) async {
    try {
      final response = await AppDio.dio.get(
        'https://www.googleapis.com/books/v1/volumes?q=$search',
      );
      return response.data['items'];
    } catch (e) {
      print('Error in getVisitsById: $e');
      rethrow;
    }
  }

  Future getBookInfo(bookInfo) async {
    try {
      final response = await AppDio.dio.get(bookInfo);
      print(response.data);
      return response.data;
    } catch (e) {
      print('Error in getVisitsById: $e');
      rethrow;
    }
  }
}
