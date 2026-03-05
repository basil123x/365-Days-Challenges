import 'package:dio/dio.dart';
import 'package:locations/core/utils/network.dart';

class LocationsRepository {
  Future<dynamic> addLocations(lat, lng) async {
    try {
      final resName = await Dio().get(
        'https://nominatim.openstreetmap.org/reverse',
        queryParameters: {'lat': lat, 'lon': lng, 'format': 'json'},
        options: Options(headers: {'User-Agent': 'YourAppNameHere'}),
      );
      print(resName.data['addresstype']);
      final response = await AppDio.dio.post(
        'Locations.php',
        data: {
          "action": "add_locations",
          "lat": lat,
          "lng": lng,
          "name": resName.data['display_name'],
          "main_type": resName.data['addresstype'],
          "type": resName.data['type'],
        },
      );
      return response.data;
    } catch (e) {
      print('Error in getVisitsById: $e');
      rethrow;
    }
  }

  Future<dynamic> getLocations() async {
    try {
      final response = await AppDio.dio.post(
        'Locations.php',
        data: {"action": "get_locations"},
      );
      if (response.data['status'] == 'success') {
        return response.data['locations'];
      }
    } catch (e) {
      print('Error in getVisitsById: $e');
      rethrow;
    }
  }
}
