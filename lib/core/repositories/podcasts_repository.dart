import 'package:dio/dio.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

class PodcastsRepository {
  final String apiKey = "DUCSTPE6GQTXHBFQFZW7";
  final String apiSecret = "v3mNw9NWxCTcgwUZ3JMgk8s9MFCf\$RLd5#rdbB7Q";

  Future getPodcasts() async {
    final dio = Dio();

    final now = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000; // unix timestamp
    final hashData = utf8.encode(apiKey + apiSecret + now.toString());
    final authHash = sha1.convert(hashData).toString();

    final response = await dio.get(
      'https://api.podcastindex.org/api/1.0/episodes/random?notcat=News,Religion&lang=ar',
      options: Options(
        headers: {
          'X-Auth-Date': now.toString(),
          'X-Auth-Key': apiKey,
          'Authorization': authHash,
          'User-Agent': 'MyFlutterApp/1.0',
        },
      ),
    );

    return response.data;
  }
}
