
import 'package:weather/domain/extensions.dart';
import 'package:weather/domain/param/weather_ui_model.dart';
import 'package:weather/repository/source/service/weather_service.dart';

import '../domain/weather_repository.dart';

class WeatherRepositoryImpl extends WeatherRepository {
  final weatherService = WeatherService();

  @override
  Future<WeatherUIModel> getWeather(String city) async {
    try{
       final result =await weatherService.getWeather(city);
       return result.toUI();
    }catch (e){
      throw Exception("hatolik");
    }
  }
}