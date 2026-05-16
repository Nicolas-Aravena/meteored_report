import 'package:meteored_report/domain/entities/weather.dart';

abstract class WeatherRepository {
  Future<Weather> getNowWeather({String location = 'pitrufquen'});
}
