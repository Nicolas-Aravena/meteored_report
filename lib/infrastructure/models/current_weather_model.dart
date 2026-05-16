class CurrentWeather {
  final String datetime;

  final double temp;
  final double feelsLike;
  final double humidity;
  final double windSpeed;
  final double windDirection;
  final double pressure;
  final double visibility;
  final double cloudCover;
  final double uvIndex;

  final String conditions;
  final String icon;

  CurrentWeather({
    required this.datetime,
    required this.temp,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.windDirection,
    required this.pressure,
    required this.visibility,
    required this.cloudCover,
    required this.uvIndex,
    required this.conditions,
    required this.icon,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    return CurrentWeather(
      datetime: json['datetime'] ?? '',

      temp: (json['temp'] ?? 0).toDouble(),

      feelsLike: (json['feelslike'] ?? 0).toDouble(),

      humidity: (json['humidity'] ?? 0).toDouble(),

      windSpeed: (json['windspeed'] ?? 0).toDouble(),

      windDirection: (json['winddir'] ?? 0).toDouble(),

      pressure: (json['pressure'] ?? 0).toDouble(),

      visibility: (json['visibility'] ?? 0).toDouble(),

      cloudCover: (json['cloudcover'] ?? 0).toDouble(),

      uvIndex: (json['uvindex'] ?? 0).toDouble(),

      conditions: json['conditions'] ?? '',

      icon: json['icon'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'datetime': datetime,
      'temp': temp,
      'feelslike': feelsLike,
      'humidity': humidity,
      'windspeed': windSpeed,
      'winddir': windDirection,
      'pressure': pressure,
      'visibility': visibility,
      'cloudcover': cloudCover,
      'uvindex': uvIndex,
      'conditions': conditions,
      'icon': icon,
    };
  }
}