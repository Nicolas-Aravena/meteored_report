import 'package:meteored_report/domain/entities/weather.dart';

abstract class WeatherDatasource {

  Future <List<Weather>> getNowWeather({int page = 1});
  
}