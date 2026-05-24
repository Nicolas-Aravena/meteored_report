import 'package:dio/dio.dart';
import 'package:meteored_report/config/constants/environment.dart';
import 'package:meteored_report/config/constants/weather_cache_config.dart';
import 'package:meteored_report/domain/datasources/weather_datasource.dart';
import 'package:meteored_report/domain/entities/weather.dart';
import 'package:meteored_report/infrastructure/cache/weather_cache_storage.dart';
import 'package:meteored_report/infrastructure/mappers/weather_mapper.dart';
import 'package:meteored_report/infrastructure/models/response_weather.dart';

class DatasourceVisualCrossing extends WeatherDatasource {
  final WeatherCacheStorage cacheStorage;

  DatasourceVisualCrossing({WeatherCacheStorage? cacheStorage})
    : cacheStorage = cacheStorage ?? WeatherCacheStorage();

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
    final now = DateTime.now();
    final encodedLocation = Uri.encodeComponent(location);
    final cachedResponse = await cacheStorage.getValidCachedResponse(
      location: location,
      now: now,
      updateInterval: _cacheUpdateInterval,
    );

    if (cachedResponse != null) {
      return _mapResponseToWeather(cachedResponse, now);
    }

    try {
      final response = await dio.get('/$encodedLocation');
      final responseData = Map<String, dynamic>.from(response.data);

      await cacheStorage.saveResponse(
        location: location,
        now: now,
        response: responseData,
      );

      return _mapResponseToWeather(responseData, now);
    } on DioException catch (error) {
      throw Exception(_getDioErrorMessage(error));
    }
  }

  Duration get _cacheUpdateInterval {
    return Duration(
      milliseconds: (WeatherCacheConfig.updateIntervalInHours * 60 * 60 * 1000)
          .round(),
    );
  }

  Weather _mapResponseToWeather(Map<String, dynamic> response, DateTime now) {
    final weatherResponse = WeatherResponse.fromJson(response);

    return WeatherMapper.weatherResponseToEntity(weatherResponse, now: now);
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
