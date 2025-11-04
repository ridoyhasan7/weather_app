import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/provider/weather_provider.dart';
import 'package:weather_app/widgets/weather_widgets.dart';


class SecoodScreen extends StatelessWidget {
  const SecoodScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<WeatherProvider>(context);
    final weather = provider.weather;
    final forecastDays = weather?.forecast?.forecastday ?? [];


    return Scaffold(
      backgroundColor: const Color(0xFF0F1423),
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios_new), color: Colors.white,),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.settings), color: Colors.white,)
        ],
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              SizedBox(height: 60),

              WeatherWidgets.buildCurrentWeather(weather),

               if (forecastDays.isNotEmpty) WeatherWidgets.buildSevenDaysForecast(forecastDays),
            ],
          ),
        ),
      ),
    );
  }
}