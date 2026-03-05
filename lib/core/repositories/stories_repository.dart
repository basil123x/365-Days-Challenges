import 'package:hobby_explorer/core/utils/network.dart';

class QuizesRepository {
  Future<dynamic> getQuiz(quizKey, quizValue) async {
    try {
      final response = await AppDio.dio.post(
        'Quiz.php',
        data: {
          "action": "get_quiz",
          "quizKey": quizKey,
          "quizValue": quizValue,
        },
      );
      return response.data;
    } catch (e) {
      print('Error in getVisitsById: $e');
      rethrow;
    }
  }
}
