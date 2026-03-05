import 'package:stories/core/utils/network.dart';

class StoriesRepository {
  Future<dynamic> getStories() async {
    try {
      final response = await AppDio.dio.get(
        'https://shortstories-api.onrender.com/',
      );
      return response.data;
    } catch (e) {
      print('Error in getVisitsById: $e');
      rethrow;
    }
  }
}
