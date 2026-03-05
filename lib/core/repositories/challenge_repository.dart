import 'package:flutter/material.dart';
import 'package:seven_days/core/utils/network.dart';

class ChallengeRepository {
  Future<dynamic> getChallenge(setState, id) async {
    try {
      final response = await AppDio.dio.post(
        'Challenges.php',
        data: {'action': 'get_challenges', 'chId': id},
      );
      if (response.data['status'] == 'success') {
        return response.data['challenge'];
      } else {
        throw Exception(response.data['message']);
      }
    } catch (e) {
      print('Error in getVisitsById: $e');
      rethrow;
    }
  }
}
