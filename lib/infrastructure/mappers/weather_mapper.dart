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
    final currentWeather = weatherResponse.currentWeather;
    final nowTime = now ?? DateTime.now();
    final today = _findTodayForecast(weatherResponse.days, nowTime);

    final currentHour = _findCurrentHour(today, nowTime);

    final temperature = currentHour?.temp ?? currentWeather.temp;
    final conditions = currentHour?.conditions ?? currentWeather.conditions;
    final icon = currentHour?.icon ?? currentWeather.icon;
    final humidity = currentHour?.humidity ?? currentWeather.humidity;
    final windSpeed = currentHour?.windSpeed ?? currentWeather.windSpeed;

    return Weather(
      temperature: temperature,
      feelsLike: currentWeather.feelsLike,
      humidity: humidity,
      windSpeed: windSpeed,
      windDirection: currentWeather.windDirection,
      pressure: currentWeather.pressure,
      visibility: currentWeather.visibility,
      cloudCover: currentWeather.cloudCover,
      uvIndex: currentWeather.uvIndex,
      conditions: conditions,
      description: weatherResponse.description,
      icon: icon,
      datetime: currentWeather.datetime,
      resolvedAddress: weatherResponse.resolvedAddress,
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
    resolvedAddress: '',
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
      temperature: dailyWeather.temp,
      feelsLike: dailyWeather.feelsLike,
      feelsLikeMax: dailyWeather.feelsLikeMax,
      feelsLikeMin: dailyWeather.feelsLikeMin,
      dewPoint: dailyWeather.dew,
      humidity: dailyWeather.humidity,
      windSpeed: dailyWeather.windSpeed,
      windGust: dailyWeather.windGust,
      pressure: dailyWeather.pressure,
      cloudCover: dailyWeather.cloudCover,
      visibility: dailyWeather.visibility,
      uvIndex: dailyWeather.uvIndex,
      precipitation: dailyWeather.precip,
      precipitationProb: dailyWeather.precipprob,
      moonPhase: dailyWeather.moonphase,
      conditions: dailyWeather.conditions,
      description: dailyWeather.description,
      icon: dailyWeather.icon,
      sunrise: dailyWeather.sunrise,
      sunset: dailyWeather.sunset,
      hours: dailyWeather.hours.map(hourlyWeatherToEntity).toList(),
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

  static hourly_model.HourlyWeather? _findCurrentHour(
    daily_model.DailyWeather? today,
    DateTime now,
  ) {
    if (today == null) return null;

    final hourStr = now.hour.toString().padLeft(2, '0');

    for (final hour in today.hours) {
      if (hour.datetime.startsWith(hourStr)) return hour;
    }

    return null;
  }

  static String _formatDate(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }
}
