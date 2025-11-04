
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/model/weather_model.dart';
import 'package:weather_app/services/api_service.dart'; // ✅ নতুন import

class WeatherProvider with ChangeNotifier {
  WeatherModel? _weather;
  bool _isLoading = false;
  String? _error;

  WeatherModel? get weather => _weather;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// 🔹 Auto fetch from device location
  Future<void> fetchWeatherFromDeviceLocation() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Check location permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission != LocationPermission.whileInUse && 
            permission != LocationPermission.always) {
          _error = "Location permission required";
          _isLoading = false;
          notifyListeners();
          return;
        }
      }

      // Get current position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
      );

      // ✅ শুধু এই line টা change - বাকি সব same
      _weather = await ApiService.getWeatherByCoordinates(
        position.latitude, 
        position.longitude
      );

      if (_weather == null) {
        _error = "Weather data not available";
      }
    } catch (e) {
      _error = "Failed to get location: ${e.toString()}";
    }

    _isLoading = false;
    notifyListeners();
  }

  /// 🔹 Refresh button er jonno
  Future<void> refreshWeather() async {
    await fetchWeatherFromDeviceLocation();
  }
}
