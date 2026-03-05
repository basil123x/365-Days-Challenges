import 'package:dio/dio.dart';
const String baseUrl = 'https://pos7d.site/Tasks/Day_4/';

class AppDio {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      contentType: 'application/json',
    ),
  );
  
}