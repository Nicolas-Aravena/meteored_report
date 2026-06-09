import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:meteored_report/infrastructure/models/geo_location_model.dart';

class GeocodingDatasource {
  final Dio _dio;

  GeocodingDatasource()
    : _dio = Dio(
        BaseOptions(
          baseUrl: 'https://nominatim.openstreetmap.org',
          queryParameters: {'format': 'json', 'limit': '5'},
          headers: {
            'User-Agent':
                'MeteoredReport/1.0 (flutter app)',
          },
        ),
      );

  Future<List<GeoLocation>> searchLocations(String query) async {
    if (query.trim().isEmpty) return [];

    try {
      final response = await _dio.get(
        '/search',
        queryParameters: {'q': query},
      );

      final List<dynamic> data = response.data as List<dynamic>;
      return data
          .map((e) => GeoLocation.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      debugPrint('Geocoding error: ${e.type} ${e.message} ${e.response?.statusCode}');
      return [];
    }
  }
}
