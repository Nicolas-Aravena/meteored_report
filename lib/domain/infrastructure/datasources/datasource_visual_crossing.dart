

import 'package:dio/dio.dart';
import 'package:meteored_report/config/constants/environment.dart';
import 'package:meteored_report/domain/datasources/weather_datasource.dart';
import 'package:meteored_report/domain/entities/weather.dart';

class DatasourceVisualCrossing  extends WeatherDatasource { 





  final dio = Dio(BaseOptions(
    baseUrl: 'https://weather.visualcrossing.com/VisualCrossingWebServices/rest/services/timeline',
    queryParameters: {
      'key': Environment.theWeatherKey,

    }
    
    ));

  @override
  Future<List<Weather>> getNowWeather({int page = 1}) async{

    final response = await dio.get ('/pitrufquen/');
    final List <Weather> weather = [];

    return weather;
  }



}