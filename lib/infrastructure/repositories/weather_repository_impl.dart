import 'package:meteored_report/domain/datasources/weather_datasource.dart';
import 'package:meteored_report/domain/entities/weather.dart';
import 'package:meteored_report/domain/repositories/weather_repository.dart';

class WeatherRepositoryImpl extends WeatherRepository {
  final WeatherDatasource datasource;

  WeatherRepositoryImpl(this.datasource);

  @override
  Future<Weather> getNowWeather({String location = 'pitrufquen'}) {
    return datasource.getNowWeather(location: location);
  }
}
