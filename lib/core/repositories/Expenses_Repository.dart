import 'package:wallet/core/utils/network.dart';

class ExpensesRepository {
  Future addExpenses(exp, expType) async {
    try {
      final response = await AppDio.dio.post(
        'Wallet.php',
        data: {'action': 'add_expenses', 'exp': exp, 'expType': expType},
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

  Future getExpenses() async {
    try {
      final response = await AppDio.dio.post(
        'Wallet.php',
        data: {'action': 'get_expenses'},
      );
      if (response.data['status'] == 'success') {
        return response.data['myExpenses'];
      } else {
        throw Exception(response.data['message']);
      }
    } catch (e) {
      print('Error in getVisitsById: $e');
      rethrow;
    }
  }
}
