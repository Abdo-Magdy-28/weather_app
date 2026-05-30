import 'package:weather_app/models/weathermodel.dart';

class WeatherStates {}

class weatherInitialstate extends WeatherStates {}

class WeatherLoadedState extends WeatherStates {
  final Weathermodel weathermodel;

  WeatherLoadedState({required this.weathermodel});
}

class WeatherFailureState extends WeatherStates {
  final String error;

  WeatherFailureState(this.error);
}
