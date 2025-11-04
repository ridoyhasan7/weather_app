import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/provider/weather_provider.dart';
import 'package:weather_app/screens/secood_screen.dart';
import 'package:weather_app/widgets/weather_widgets.dart';  // ✅ নতুন import

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Auto fetch location when app starts
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<WeatherProvider>(context, listen: false)
          .fetchWeatherFromDeviceLocation();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);
    final weather = provider.weather;
    final forecastDays = weather?.forecast?.forecastday ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFF0F1423),

      appBar: AppBar(

        leading: IconButton(onPressed: (){},
         icon: Icon(Icons.window),color: Colors.white,),
        backgroundColor: Colors.transparent,
        actions: [
          Icon(Icons.sunny,color: Colors.white,),
          SizedBox(width: 20),
          Icon(Icons.nightlight_round,color: Colors.white),
          SizedBox(width: 20,),
        ],
      ),

      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : provider.error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.location_off,
                        color: Colors.white,
                        size: 50,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        provider.error!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () => provider.fetchWeatherFromDeviceLocation(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1C2541),
                        ),
                        child: const Text(
                          "Try Again",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                )
              : SafeArea(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Header Section
                        WeatherWidgets.buildHeader(weather, provider),
                        
                        // Current Weather Section
                        WeatherWidgets.buildCurrentWeather(weather),

                        SizedBox(height: 20,),

                         InkWell(
                          onTap: () {
                            Navigator.push(context,
                             MaterialPageRoute(builder: 
                             (_) => SecoodScreen()));
                          },
                           child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.white.withOpacity(0.3)),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child:  Center(
                                    child: Text(
                                    "View Full Report",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    )),
                                  ),
                                ),
                         ),
                        
                        // Today's Forecast
                        if (forecastDays.isNotEmpty) WeatherWidgets.buildTodayForecast(forecastDays.first),
                        
                        // Tomorrow's Forecast
                        if (forecastDays.length > 1) WeatherWidgets.buildTomorrowForecast(forecastDays[1]),
                        
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
    );
  }
}