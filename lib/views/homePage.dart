import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/Get_Weather_Cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/Get_Weather_Cubit/get_weather_states.dart';
import 'package:weather_app/views/searchview.dart';
import 'package:weather_app/widgets/noinfo.dart';
import 'package:weather_app/widgets/weatherinfo.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan,
        title: const Text('Weather App'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return Searchview();
                  },
                ),
              );
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: BlocBuilder<GetWeatherCubit, WeatherStates>(
        builder: (context, state) {
          if (state is weatherInitialstate) {
            return Noinfo();
          } else if (state is WeatherLoadedState) {
            return Weatherinfo(weathermodel: state.weathermodel);
          } else if (state is WeatherFailureState) {
            return Padding(
              padding: const EdgeInsets.all(45.0),
              child: Center(
                child: Text(state.error, style: TextStyle(fontSize: 25)),
              ),
            );
          } else {
            return Text("data");
          }
        },
      ),
    );
  }
}
