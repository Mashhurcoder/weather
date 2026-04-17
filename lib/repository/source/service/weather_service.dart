import 'package:dio/dio.dart';

import '../response/weather_response.dart';

class WeatherService {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.openweathermap.org/data/2.5/',
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 30),
      sendTimeout: Duration(seconds: 30),
    ),
  );

  Future<WeatherResponse> getWeather(String city) async {
    try {
      final response = await dio.get(
        'weather',
        queryParameters: {
          'q': city,
          'appid': '0b47a6868458f30814b295c547203a75',
          'units': 'metric',
          'lang': 'uz',
        },
      );
      return WeatherResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}

