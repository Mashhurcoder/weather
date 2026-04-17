part of 'weather_bloc.dart';

@immutable
sealed class WeatherState {}
final class WeatherInitial extends WeatherState {}
final class WeatherLoading extends WeatherState {}
final class WeatherFail extends WeatherState {
  final String message;
  WeatherFail(this.message);
}
final class WeatherSuccess extends WeatherState {
  final WeatherUIModel uiModel;
  WeatherSuccess(this.uiModel);
}


enum Status { initial, loading, fail, success }
