import 'package:meteored_report/infrastructure/models/hourly_weather_model.dart';

class DailyWeather {
  final String datetime;

  final double tempMax;
  final double tempMin;
  final double temp;
  final double feelsLike;
  final double feelsLikeMax;
  final double feelsLikeMin;
  final double dew;
  final double humidity;
  final double windSpeed;
  final double windGust;
  final double pressure;
  final double cloudCover;
  final double visibility;
  final double uvIndex;
  final double precip;
  final double precipprob;
  final double moonphase;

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
    required this.temp,
    required this.feelsLike,
    required this.feelsLikeMax,
    required this.feelsLikeMin,
    required this.dew,
    required this.humidity,
    required this.windSpeed,
    required this.windGust,
    required this.pressure,
    required this.cloudCover,
    required this.visibility,
    required this.uvIndex,
    required this.precip,
    required this.precipprob,
    required this.moonphase,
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
      temp: (json['temp'] ?? 0).toDouble(),
      feelsLike: (json['feelslike'] ?? 0).toDouble(),
      feelsLikeMax: (json['feelslikemax'] ?? 0).toDouble(),
      feelsLikeMin: (json['feelslikemin'] ?? 0).toDouble(),
      dew: (json['dew'] ?? 0).toDouble(),
      humidity: (json['humidity'] ?? 0).toDouble(),
      windSpeed: (json['windspeed'] ?? 0).toDouble(),
      windGust: (json['windgust'] ?? 0).toDouble(),
      pressure: (json['pressure'] ?? 0).toDouble(),
      cloudCover: (json['cloudcover'] ?? 0).toDouble(),
      visibility: (json['visibility'] ?? 0).toDouble(),
      uvIndex: (json['uvindex'] ?? 0).toDouble(),
      precip: (json['precip'] ?? 0).toDouble(),
      precipprob: (json['precipprob'] ?? 0).toDouble(),
      moonphase: (json['moonphase'] ?? 0).toDouble(),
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
      'temp': temp,
      'feelslike': feelsLike,
      'feelslikemax': feelsLikeMax,
      'feelslikemin': feelsLikeMin,
      'dew': dew,
      'humidity': humidity,
      'windspeed': windSpeed,
      'windgust': windGust,
      'pressure': pressure,
      'cloudcover': cloudCover,
      'visibility': visibility,
      'uvindex': uvIndex,
      'precip': precip,
      'precipprob': precipprob,
      'moonphase': moonphase,
      'conditions': conditions,
      'description': description,
      'icon': icon,
      'sunrise': sunrise,
      'sunset': sunset,
      'hours': hours.map((x) => x.toJson()).toList(),
    };
  }
}
