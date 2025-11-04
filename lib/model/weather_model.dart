// Simple Weather Model - শুধু necessary fields

class WeatherModel {
  Location? location;
  Current? current;
  Forecast? forecast;

  WeatherModel({this.location, this.current, this.forecast});

  factory WeatherModel.fromJson(Map<String, dynamic> json) => WeatherModel(
        location: Location.fromJson(json["location"]),
        current: Current.fromJson(json["current"]),
        forecast: Forecast.fromJson(json["forecast"]),
      );
}

class Location {
  String? name;
  String? region;

  Location({this.name, this.region});

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        name: json["name"],
        region: json["region"],
      );
}

class Current {
  double? tempC;
  double? feelslikeC;
  double? windKph;
  int? humidity;
  Condition? condition;

  Current({this.tempC, this.feelslikeC, this.windKph, this.humidity, this.condition});

  factory Current.fromJson(Map<String, dynamic> json) => Current(
        tempC: json["temp_c"]?.toDouble(),
        feelslikeC: json["feelslike_c"]?.toDouble(),
        windKph: json["wind_kph"]?.toDouble(),
        humidity: json["humidity"],
        condition: Condition.fromJson(json["condition"]),
      );
}

class Condition {
  String? text;
  String? icon;

  Condition({this.text, this.icon});

  factory Condition.fromJson(Map<String, dynamic> json) => Condition(
        text: json["text"],
        icon: json["icon"],
      );
}

class Forecast {
  List<Forecastday>? forecastday;

  Forecast({this.forecastday});

  factory Forecast.fromJson(Map<String, dynamic> json) => Forecast(
        forecastday: List<Forecastday>.from(json["forecastday"].map((x) => Forecastday.fromJson(x))),
      );
}

class Forecastday {
  String? date;
  Day? day;
  List<Hour>? hour;

  Forecastday({this.date, this.day, this.hour});

  factory Forecastday.fromJson(Map<String, dynamic> json) => Forecastday(
        date: json["date"],
        day: Day.fromJson(json["day"]),
        hour: List<Hour>.from(json["hour"].map((x) => Hour.fromJson(x))),
      );
}

class Day {
  double? maxtempC;
  double? mintempC;
  double? avgtempC;
  int? avghumidity;
  double? maxwindKph;
  Condition? condition;

  Day({this.maxtempC, this.mintempC, this.avgtempC, this.avghumidity, this.maxwindKph, this.condition});

  factory Day.fromJson(Map<String, dynamic> json) => Day(
        maxtempC: json["maxtemp_c"]?.toDouble(),
        mintempC: json["mintemp_c"]?.toDouble(),
        avgtempC: json["avgtemp_c"]?.toDouble(),
        avghumidity: json["avghumidity"],
        maxwindKph: json["maxwind_kph"]?.toDouble(),
        condition: Condition.fromJson(json["condition"]),
      );
}

class Hour {
  String? time;
  double? tempC;

  Hour({this.time, this.tempC});

  factory Hour.fromJson(Map<String, dynamic> json) => Hour(
        time: json["time"],
        tempC: json["temp_c"]?.toDouble(),
      );
}