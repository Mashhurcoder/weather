import 'package:flutter/cupertino.dart';
import 'package:weather/domain/param/weather_ui_model.dart';

import '../repository/source/response/weather_response.dart';

extension WeatherMapper on WeatherResponse {
  WeatherUIModel toUI() {
    return WeatherUIModel(
      cityName: name ?? "Toshkent",
      temperature: main?.temp ?? 0.0,
      description: weather?.first.description ?? "Noma'lum",
      humidity: main?.humidity ?? 0,
      windSpeed: wind?.speed ?? 0.0,
      icon: weather?.first.icon ?? "01d",
    );
  }
}
