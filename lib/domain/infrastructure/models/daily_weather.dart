import 'package:meteored_report/domain/infrastructure/models/hourly_weather.dart';

class DailyWeather {
  final String datetime;

  final double tempMax;
  final double tempMin;
  final double humidity;
  final double windSpeed;

  final String conditions;
  final String description;
  final String icon;

  final String sunrise;
  final String sunset;

  final List<HourlyWeather> hours;

  DailyWeather({
    required this.datetime,
    required this.tempMax,
    required this.tempMin,
    required this.humidity,
    required this.windSpeed,
    required this.conditions,
    required this.description,
    required this.icon,
    required this.sunrise,
    required this.sunset,
    required this.hours,
  });

  factory DailyWeather.fromJson(Map<String, dynamic> json) {
    return DailyWeather(
      datetime: json['datetime'] ?? '',

      tempMax: (json['tempmax'] ?? 0).toDouble(),

      tempMin: (json['tempmin'] ?? 0).toDouble(),

      humidity: (json['humidity'] ?? 0).toDouble(),

      windSpeed: (json['windspeed'] ?? 0).toDouble(),

      conditions: json['conditions'] ?? '',

      description: json['description'] ?? '',

      icon: json['icon'] ?? '',

      sunrise: json['sunrise'] ?? '',

      sunset: json['sunset'] ?? '',

      hours: json['hours'] == null
          ? []
          : List<HourlyWeather>.from(
              json['hours'].map(
                (x) => HourlyWeather.fromJson(x),
              ),
            ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'datetime': datetime,
      'tempmax': tempMax,
      'tempmin': tempMin,
      'humidity': humidity,
      'windspeed': windSpeed,
      'conditions': conditions,
      'description': description,
      'icon': icon,
      'sunrise': sunrise,
      'sunset': sunset,
      'hours': hours.map((x) => x.toJson()).toList(),
    };
  }
}
