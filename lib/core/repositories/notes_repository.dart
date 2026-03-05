import 'package:dailyinminute/core/utils/network.dart';

class NotesRepository {
  Future<dynamic> addNotes(note) async {
    try {
      final response = await AppDio.dio.post(
        'addNotes.php',
        data: {
          'action': 'add_notes',
          'note': note,
          'time': DateTime.now().toString().split(" ")[1],
          'date': DateTime.now().toString().split(" ")[0],
        },
      );
      if (response.data['status'] == 'success') {
        return response.data;
      } else {
        throw Exception(response.data['message']);
      }
    } catch (e) {
      print('Error in getVisitsById: $e');
      rethrow;
    }
  }

  Future<dynamic> getNotes() async {
    try {
      final response = await AppDio.dio.post(
        'addNotes.php',
        data: {'action': 'get_notes'},
      );
      if (response.data['status'] == 'success') {
        return response.data['notes'];
      } else {
        throw Exception(response.data['message']);
      }
    } catch (e) {
      print('Error in getVisitsById: $e');
      rethrow;
    }
  }
}
