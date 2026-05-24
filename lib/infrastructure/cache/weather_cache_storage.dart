import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class WeatherCacheStorage {
  static const _cachePrefix = 'weather_cache';

  Future<Map<String, dynamic>?> getValidCachedResponse({
    required String location,
    required DateTime now,
    required Duration updateInterval,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    final cachedDate = preferences.getString(_getCacheDateKey(location));
    final cachedAt = preferences.getString(_getCacheUpdatedAtKey(location));
    final cachedJson = preferences.getString(_getCacheKey(location));

    if (cachedDate != _formatDate(now) ||
        cachedAt == null ||
        cachedJson == null) {
      return null;
    }

    final cachedDateTime = DateTime.tryParse(cachedAt);

    if (cachedDateTime == null ||
        now.difference(cachedDateTime) >= updateInterval) {
      return null;
    }

    return json.decode(cachedJson) as Map<String, dynamic>;
  }

  Future<void> saveResponse({
    required String location,
    required DateTime now,
    required Map<String, dynamic> response,
  }) async {
    final preferences = await SharedPreferences.getInstance();

    await preferences.setString(_getCacheDateKey(location), _formatDate(now));
    await preferences.setString(
      _getCacheUpdatedAtKey(location),
      now.toIso8601String(),
    );
    await preferences.setString(_getCacheKey(location), json.encode(response));
  }

  String _getCacheKey(String location) {
    return '${_cachePrefix}_${_normalizeLocation(location)}_json';
  }

  String _getCacheDateKey(String location) {
    return '${_cachePrefix}_${_normalizeLocation(location)}_date';
  }

  String _getCacheUpdatedAtKey(String location) {
    return '${_cachePrefix}_${_normalizeLocation(location)}_updated_at';
  }

  String _normalizeLocation(String location) {
    return location.trim().toLowerCase().replaceAll(RegExp(r'\s+'), '_');
  }

  String _formatDate(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }
}
