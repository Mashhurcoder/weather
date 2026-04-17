part of 'weather_bloc.dart';

@immutable
sealed class WeatherEvent {}
class GetWeatherByLocation extends WeatherEvent{}
class GetWeatherByCity extends WeatherEvent{
  final String city;
  GetWeatherByCity(this.city);
}


