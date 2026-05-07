import 'package:meteored_report/domain/entities/weather.dart';

abstract class WeatherRepository {

  Future <List<Weather>> getNowWeather({int page = 1});
  
}