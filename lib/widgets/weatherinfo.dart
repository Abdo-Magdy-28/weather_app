import 'package:flutter/material.dart';
import 'package:weather_app/models/weathermodel.dart';

class Weatherinfo extends StatelessWidget {
  final Weathermodel weathermodel;
  const Weatherinfo({required this.weathermodel});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,

      children: [
        Text(weathermodel.cityname, style: TextStyle(fontSize: 24)),
        Column(
          children: [
            Text("Last Updated at :", style: TextStyle(fontSize: 18)),
            Text(weathermodel.date, style: TextStyle(fontSize: 18)),
          ],
        ),
        SizedBox(height: 40),
        Row(
          children: [
            SizedBox(width: 10),
            Image.asset('assets/images/snow.png'),
            SizedBox(width: 60),
            Text(weathermodel.temp.toString(), style: TextStyle(fontSize: 24)),
            SizedBox(width: 40),
            Column(
              children: [
                Row(
                  children: [
                    Text("MaxTemp: ", style: TextStyle(fontSize: 14)),
                    Text(
                      weathermodel.maxtemp.toString(),
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text("Minitemp: ", style: TextStyle(fontSize: 14)),
                    Text(
                      weathermodel.minitemp.toString(),
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 40),
        Text(weathermodel.condition, style: TextStyle(fontSize: 24)),
      ],
    );
  }
}
