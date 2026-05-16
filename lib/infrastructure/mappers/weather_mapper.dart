import 'package:meteored_report/domain/entities/weather.dart';
import 'package:meteored_report/infrastructure/models/current_weather_model.dart';
import 'package:meteored_report/infrastructure/models/daily_weather_model.dart'
    as daily_model;
import 'package:meteored_report/infrastructure/models/hourly_weather_model.dart'
    as hourly_model;
import 'package:meteored_report/infrastructure/models/response_weather.dart';

class WeatherMapper {
  static Weather weatherResponseToEntity(WeatherResponse weatherResponse) {
    final currentWeather = weatherResponse.currentWeather;
    final today = weatherResponse.days.isEmpty
        ? null
        : weatherResponse.days.first;

    return Weather(
      temperature: currentWeather.temp,
      feelsLike: currentWeather.feelsLike,
      humidity: currentWeather.humidity,
      windSpeed: currentWeather.windSpeed,
      windDirection: currentWeather.windDirection,
      pressure: currentWeather.pressure,
      visibility: currentWeather.visibility,
      cloudCover: currentWeather.cloudCover,
      uvIndex: currentWeather.uvIndex,
      conditions: currentWeather.conditions,
      description: weatherResponse.description,
      icon: currentWeather.icon,
      datetime: currentWeather.datetime,
      dailyForecast: weatherResponse.days.map(dailyWeatherToEntity).toList(),
      hourlyForecast: today == null
          ? []
          : today.hours.map(hourlyWeatherToEntity).toList(),
    );
  }

  static Weather weatherToEntity(CurrentWeather currentWeather) => Weather(
    temperature: currentWeather.temp,
    feelsLike: currentWeather.feelsLike,
    humidity: currentWeather.humidity,
    windSpeed: currentWeather.windSpeed,
    windDirection: currentWeather.windDirection,
    pressure: currentWeather.pressure,
    visibility: currentWeather.visibility,
    cloudCover: currentWeather.cloudCover,
    uvIndex: currentWeather.uvIndex,
    conditions: currentWeather.conditions,
    icon: currentWeather.icon,
    datetime: currentWeather.datetime,
    description: '',
    dailyForecast: [],
    hourlyForecast: [],
  );

  static DailyWeather dailyWeatherToEntity(
    daily_model.DailyWeather dailyWeather,
  ) {
    return DailyWeather(
      date: dailyWeather.datetime,
      tempMax: dailyWeather.tempMax,
      tempMin: dailyWeather.tempMin,
      humidity: dailyWeather.humidity,
      windSpeed: dailyWeather.windSpeed,
      conditions: dailyWeather.conditions,
      description: dailyWeather.description,
      icon: dailyWeather.icon,
      sunrise: dailyWeather.sunrise,
      sunset: dailyWeather.sunset,
    );
  }

  static HourlyWeather hourlyWeatherToEntity(
    hourly_model.HourlyWeather hourlyWeather,
  ) {
    return HourlyWeather(
      time: hourlyWeather.datetime,
      temperature: hourlyWeather.temp,
      humidity: hourlyWeather.humidity,
      windSpeed: hourlyWeather.windSpeed,
      conditions: hourlyWeather.conditions,
      icon: hourlyWeather.icon,
    );
  }
}
