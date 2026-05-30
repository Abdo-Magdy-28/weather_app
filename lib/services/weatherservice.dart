import 'dart:async';

import 'package:dio/dio.dart';
import 'package:weather_app/models/weathermodel.dart';

class Weatherservice {
  final String baseurl = 'https://api.weatherapi.com/v1';
  final String apikey = 'fbca1b14c7e64d29a51184239250610';
  Dio dio;
  Weatherservice(this.dio);
  Future<Weathermodel> getcurrentweather({required String city}) async {
    try {
      Response response = await dio.get(
        "$baseurl/forecast.json?key=$apikey&q=$city&days=1&aqi=no&alerts=no",
      );
      Weathermodel weathermodel = Weathermodel.fromjson(response.data);
      return weathermodel;
    } on DioException catch (e) {
      final String error =
          e.response?.data['error']['message'] ??
          'Oops there was an error , Try  later';
      throw Exception(error);
    } catch (e) {
      throw Exception('OOps there was an error , try later');
    }
  }
}
