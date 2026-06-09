class Weather {
  final double temperature;
  final double feelsLike;
  final double humidity;

  final double windSpeed;
  final double windDirection;

  final double pressure;
  final double visibility;
  final double cloudCover;

  final double uvIndex;

  final String conditions;
  final String description;
  final String icon;

  final String datetime;
  final String resolvedAddress;

  final List<DailyWeather> dailyForecast;
  final List<HourlyWeather> hourlyForecast;

  Weather({
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.windDirection,
    required this.pressure,
    required this.visibility,
    required this.cloudCover,
    required this.uvIndex,
    required this.conditions,
    required this.description,
    required this.icon,
    required this.datetime,
    required this.resolvedAddress,
    required this.dailyForecast,
    required this.hourlyForecast,
  });
}

class DailyWeather {
  final String date;

  final double tempMax;
  final double tempMin;
  final double temperature;
  final double feelsLike;
  final double feelsLikeMax;
  final double feelsLikeMin;
  final double dewPoint;

  final double humidity;
  final double windSpeed;
  final double windGust;
  final double pressure;
  final double cloudCover;
  final double visibility;
  final double uvIndex;

  final double precipitation;
  final double precipitationProb;
  final double moonPhase;

  final String conditions;
  final String description;
  final String icon;

  final String sunrise;
  final String sunset;

  final List<HourlyWeather> hours;

  DailyWeather({
    required this.date,
    required this.tempMax,
    required this.tempMin,
    required this.temperature,
    required this.feelsLike,
    required this.feelsLikeMax,
    required this.feelsLikeMin,
    required this.dewPoint,
    required this.humidity,
    required this.windSpeed,
    required this.windGust,
    required this.pressure,
    required this.cloudCover,
    required this.visibility,
    required this.uvIndex,
    required this.precipitation,
    required this.precipitationProb,
    required this.moonPhase,
    required this.conditions,
    required this.description,
    required this.icon,
    required this.sunrise,
    required this.sunset,
    required this.hours,
  });
}

class HourlyWeather {
  final String time;

  final double temperature;
  final double humidity;

  final double windSpeed;

  final String conditions;
  final String icon;

  HourlyWeather({
    required this.time,
    required this.temperature,
    required this.humidity,
    required this.windSpeed,
    required this.conditions,
    required this.icon,
  });
}