import 'package:quotes/core/utils/network.dart';

class QuotesRepository {
  Future<dynamic> getQuote() async {
    try {
      final response = await AppDio.dio.get(
        'https://zenquotes.io/api/quotes',
      );
      return response.data;
    } catch (e) {
      print('Error in getVisitsById: $e');
      rethrow;
    }
  }
}
