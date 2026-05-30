import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/Get_Weather_Cubit/get_weather_states.dart';
import 'package:weather_app/models/weathermodel.dart';
import 'package:weather_app/services/weatherservice.dart';

class GetWeatherCubit extends Cubit<WeatherStates> {
  GetWeatherCubit() : super(weatherInitialstate());
  GetWeather({required String cityname}) async {
    try {
      Weathermodel weathermodel = await Weatherservice(
        Dio(),
      ).getcurrentweather(city: cityname);
      emit(WeatherLoadedState(weathermodel: weathermodel));
    } catch (e) {
      emit(WeatherFailureState(e.toString()));
    }
  }
}
