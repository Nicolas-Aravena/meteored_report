import 'package:flutter/material.dart';

class WeatherIconMapper {

  static IconData getIcon(String icon) {

    switch (icon) {

      case 'clear-day':
        return Icons.wb_sunny;

      case 'clear-night':
        return Icons.nightlight_round;

      case 'partly-cloudy-day':
        return Icons.cloud_queue;

      case 'partly-cloudy-night':
        return Icons.cloud_queue;

      case 'cloudy':
        return Icons.cloud;

      case 'rain':
        return Icons.water_drop;

      case 'snow':
        return Icons.ac_unit;

      case 'fog':
        return Icons.foggy;

      case 'wind':
        return Icons.air;

      case 'thunder-rain':
        return Icons.thunderstorm;

      default:
        return Icons.wb_sunny;
    }
  }
}