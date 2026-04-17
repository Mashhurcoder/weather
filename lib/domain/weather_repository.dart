import 'package:weather/domain/param/weather_ui_model.dart';

abstract class WeatherRepository {
  Future<WeatherUIModel>getWeather(String city);
}