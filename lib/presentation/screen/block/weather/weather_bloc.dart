import 'package:bloc/bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:meta/meta.dart';
import 'package:weather/domain/param/weather_ui_model.dart';
import 'package:weather/repository/weather_repository_impl.dart';

import '../../../../domain/weather_repository.dart';

part 'weather_event.dart';
part 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final WeatherRepository repository = WeatherRepositoryImpl();
  WeatherBloc() : super(WeatherInitial()) {
      on<GetWeatherByCity>((event, emit)async {
        emit (WeatherLoading());
        try{
          final result = await repository.getWeather(event.city);
          emit(WeatherSuccess(result));
          }catch (e){
          emit(WeatherFail(e.toString()));
        }
      });
      on<GetWeatherByLocation>((event, emit) async {
        emit(WeatherLoading());
        try {
          Position position = await Geolocator.getCurrentPosition(
              locationSettings: LocationSettings(
                  accuracy: LocationAccuracy.high,
                  distanceFilter: 500
              )
          );

          List<Placemark> placemarks = await placemarkFromCoordinates(
            position.latitude,
            position.longitude,
          );

          String? cityName = placemarks.first.locality;

          if (cityName != null) {

            final result = await repository.getWeather(cityName);
            emit(WeatherSuccess(result));
          } else {
            emit(WeatherFail("Shahar nomi aniqlanmadi"));
          }
        } catch (e) {
          emit(WeatherFail("Joylashuvni aniqlashda xatolik: $e"));
        }
      });
  }
}
