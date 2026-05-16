
class HourlyWeather {
  final String datetime;

  final double temp;
  final double humidity;
  final double windSpeed;

  final String conditions;
  final String icon;

  HourlyWeather({
    required this.datetime,
    required this.temp,
    required this.humidity,
    required this.windSpeed,
    required this.conditions,
    required this.icon,
  });

  factory HourlyWeather.fromJson(Map<String, dynamic> json) {
    return HourlyWeather(
      datetime: json['datetime'] ?? '',

      temp: (json['temp'] ?? 0).toDouble(),

      humidity: (json['humidity'] ?? 0).toDouble(),

      windSpeed: (json['windspeed'] ?? 0).toDouble(),

      conditions: json['conditions'] ?? '',

      icon: json['icon'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'datetime': datetime,
      'temp': temp,
      'humidity': humidity,
      'windspeed': windSpeed,
      'conditions': conditions,
      'icon': icon,
    };
  }
}