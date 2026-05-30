import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/Get_Weather_Cubit/get_weather_cubit.dart';

class Searchview extends StatelessWidget {
  const Searchview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text("Search a City"),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            decoration: InputDecoration(
              suffixIcon: GestureDetector(
                child: Icon(Icons.search),
                onTap: () {},
              ),
              label: Text("Search"),

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              hintText: "Enter City Name",
              hintStyle: TextStyle(fontWeight: FontWeight.w300),
            ),
            onSubmitted: (value) async {
              var weathercubit = BlocProvider.of<GetWeatherCubit>(context);
              weathercubit.GetWeather(cityname: value);
              Navigator.of(context).pop();
            },
          ),
        ),
      ),
    );
  }
}
