import 'package:dio/dio.dart';
import 'package:meteored_report/config/constants/environment.dart';
import 'package:meteored_report/domain/datasources/weather_datasource.dart';
import 'package:meteored_report/domain/entities/weather.dart';
import 'package:meteored_report/infrastructure/mappers/weather_mapper.dart';
import 'package:meteored_report/infrastructure/models/response_weather.dart';

class DatasourceVisualCrossing extends WeatherDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl:
          'https://weather.visualcrossing.com/VisualCrossingWebServices/rest/services/timeline',
      queryParameters: {
        'key': Environment.theWeatherKey,
        'unitGroup': 'metric',
        'contentType': 'json',
      },
    ),
  );

  @override
  Future<Weather> getNowWeather({String location = 'pitrufquen'}) async {
    final encodedLocation = Uri.encodeComponent(location);

    try {
      final response = await dio.get('/$encodedLocation');
      final weatherResponse = WeatherResponse.fromJson(response.data);

      return WeatherMapper.weatherResponseToEntity(weatherResponse);
    } on DioException catch (error) {
      throw Exception(_getDioErrorMessage(error));
    }
  }

  String _getDioErrorMessage(DioException error) {
    if (error.type == DioExceptionType.connectionError) {
      return 'No se pudo conectar con Visual Crossing. Revisa internet, DNS o permisos de red del dispositivo.';
    }

    final statusCode = error.response?.statusCode;

    if (statusCode == 401 || statusCode == 403) {
      return 'La API key de Visual Crossing no es valida o no tiene permisos.';
    }

    if (statusCode == 400) {
      return 'La ubicacion enviada a Visual Crossing no es valida.';
    }

    return 'Error al cargar el clima desde Visual Crossing.';
  }
}
