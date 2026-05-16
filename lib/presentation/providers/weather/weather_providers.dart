import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meteored_report/domain/entities/weather.dart';
import 'package:meteored_report/presentation/providers/weather/weahter_repository_provider.dart';

final currentWeatherProvider = FutureProvider.family<Weather, String>((
  ref,
  location,
) {
  final weatherRepository = ref.watch(weatherRepositoryProvider);

  return weatherRepository.getNowWeather(location: location);
});
