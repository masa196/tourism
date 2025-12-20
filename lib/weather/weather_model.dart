class WeatherModel {
  final String name;
  final double tempC;
  final String condition;
  final String icon;
  final double windKph;
  final double humidity;
  final double pressureMb;
  final List<ForecastDay> forecast;

  WeatherModel({
    required this.name,
    required this.tempC,
    required this.condition,
    required this.icon,
    required this.windKph,
    required this.humidity,
    required this.pressureMb,
    required this.forecast,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      name: json['location']['name'] ?? '',
      tempC: json['current']['temp_c']?.toDouble() ?? 0.0,
      condition: json['current']['condition']['text'] ?? '',
      icon: json['current']['condition']['icon'] ?? '',
      windKph: json['current']['wind_kph']?.toDouble() ?? 0.0,
      humidity: json['current']['humidity']?.toDouble() ?? 0.0,
      pressureMb: json['current']['pressure_mb']?.toDouble() ?? 0.0,
      forecast: (json['forecast']['forecastday'] as List)
          .map((item) => ForecastDay.fromJson(item))
          .toList(),
    );
  }
}

class ForecastDay {
  final String date;
  final double maxTemp;
  final double minTemp;
  final String condition;
  final String icon;

  ForecastDay({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.condition,
    required this.icon,
  });

  factory ForecastDay.fromJson(Map<String, dynamic> json) {
    return ForecastDay(
      date: json['date'] ?? '',
      maxTemp: json['day']['maxtemp_c']?.toDouble() ?? 0.0,
      minTemp: json['day']['mintemp_c']?.toDouble() ?? 0.0,
      condition: json['day']['condition']['text'] ?? '',
      icon: json['day']['condition']['icon'] ?? '',
    );
  }
}
