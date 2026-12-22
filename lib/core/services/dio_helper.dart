import 'package:dio/dio.dart';

/// Set at build time, so the key never lives in the code:
/// flutter run --dart-define-from-file=api_keys.json
const exerciseApiKey = String.fromEnvironment('EXERCISE_API_KEY');

class DioHelper {
  static late Dio dio;

  static init() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://exercisedb.p.rapidapi.com/exercises',
        receiveDataWhenStatusError: true,
      ),
    );
  }

  static Future<Response> getData({
    required String url,
    Map<String, dynamic>? query,
    String lang = 'en',
    String? token,
  }) async
  {
    dio.options.headers =
    {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      "x-rapidapi-host": "exercisedb.p.rapidapi.com",
      "x-rapidapi-key": exerciseApiKey,
    };

    return await dio.get(
      url,
      queryParameters: query??null,
    );
  }

  static Future<Response> postData({
    required String url,
    Map<String, dynamic>? query,
    required Map<String, dynamic>? data,
    String lang = 'en',
    String? token,
  }) async
  {
    dio.options.headers =
    {
      'Content-Type':'application/json',
      'lang':lang,
      'Authorization': token??'',
    };

    return dio.post(
      url,
      queryParameters: query,
      data: data!,
    );
  }

  static Future<Response> putData({
    required String url,
    Map<String, dynamic>? query,
    required Map<String, dynamic> data,
    String lang = 'en',
    String? token,
  }) async
  {
    dio.options.headers =
    {
      'Content-Type':'application/json',
      'lang':lang,
      'Authorization': token??'',
    };

    return dio.put(
      url,
      queryParameters: query,
      data: data,
    );
  }
}