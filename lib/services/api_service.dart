import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/model/weather_model.dart';

class ApiService {
  static final apiKey = dotenv.env ['API_KEY'] ;
  
  static Future<WeatherModel?> getWeatherByCoordinates(double lat, double lon) async {
    try {
      final baseurl = Uri.parse(
        "https://api.weatherapi.com/v1/forecast.json?key=$apiKey&q=$lat,$lon&days=7&aqi=no&alerts=no",
      );

      final response = await http.get(baseurl);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return WeatherModel.fromJson(data);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}

