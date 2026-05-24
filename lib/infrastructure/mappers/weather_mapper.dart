import 'package:meteored_report/domain/entities/weather.dart';
import 'package:meteored_report/infrastructure/models/current_weather_model.dart';
import 'package:meteored_report/infrastructure/models/daily_weather_model.dart'
    as daily_model;
import 'package:meteored_report/infrastructure/models/hourly_weather_model.dart'
    as hourly_model;
import 'package:meteored_report/infrastructure/models/response_weather.dart';

class WeatherMapper {
  static Weather weatherResponseToEntity(
    WeatherResponse weatherResponse, {
    DateTime? now,
  }) {
    final currentDateTime = now ?? DateTime.now();
    final currentWeather = weatherResponse.currentWeather;
    final today = _findTodayForecast(weatherResponse.days, currentDateTime);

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
          : today.hours
                .where((hourlyWeather) {
                  return _isCurrentOrFutureHour(
                    hourlyWeather.datetime,
                    currentDateTime,
                  );
                })
                .map(hourlyWeatherToEntity)
                .toList(),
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

  static daily_model.DailyWeather? _findTodayForecast(
    List<daily_model.DailyWeather> days,
    DateTime now,
  ) {
    if (days.isEmpty) return null;

    final today = _formatDate(now);

    for (final day in days) {
      if (day.datetime == today) return day;
    }

    return days.first;
  }

  static bool _isCurrentOrFutureHour(String time, DateTime now) {
    final hour = int.tryParse(time.split(':').first);

    if (hour == null) return true;

    return hour >= now.hour;
  }

  static String _formatDate(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }
}
