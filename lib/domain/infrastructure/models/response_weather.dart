// To parse this JSON data:
//
// final weatherResponse = weatherResponseFromJson(response.body);

import 'dart:convert';

import 'package:meteored_report/domain/infrastructure/models/current_weather.dart';
import 'package:meteored_report/domain/infrastructure/models/daily_weather.dart';

WeatherResponse weatherResponseFromJson(String str) {
  return WeatherResponse.fromJson(json.decode(str));
}

String weatherResponseToJson(WeatherResponse data) {
  return json.encode(data.toJson());
}

class WeatherResponse {
  final double latitude;
  final double longitude;
  final String resolvedAddress;
  final String timezone;
  final String description;

  final CurrentWeather currentWeather;
  final List<DailyWeather> days;

  WeatherResponse({
    required this.latitude,
    required this.longitude,
    required this.resolvedAddress,
    required this.timezone,
    required this.description,
    required this.currentWeather,
    required this.days,
  });

  factory WeatherResponse.fromJson(Map<String, dynamic> json) {
    return WeatherResponse(
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),
      resolvedAddress: json['resolvedAddress'] ?? '',
      timezone: json['timezone'] ?? '',
      description: json['description'] ?? '',

      currentWeather: CurrentWeather.fromJson(
        json['currentConditions'] ?? {},
      ),

      days: json['days'] == null
          ? []
          : List<DailyWeather>.from(
              json['days'].map(
                (x) => DailyWeather.fromJson(x),
              ),
            ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'resolvedAddress': resolvedAddress,
      'timezone': timezone,
      'description': description,
      'currentConditions': currentWeather.toJson(),
      'days': days.map((x) => x.toJson()).toList(),
    };
  }
}
