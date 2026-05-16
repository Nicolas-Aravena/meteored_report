import 'package:meteored_report/domain/entities/weather.dart';

abstract class WeatherDatasource {
  Future<Weather> getNowWeather({String location = 'pitrufquen'});
}
