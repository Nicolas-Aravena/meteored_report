import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meteored_report/domain/entities/weather.dart';
import 'package:meteored_report/presentation/providers/weather/weahter_repository_provider.dart';

class CurrentLocationNotifier extends Notifier<String> {
  @override
  String build() => 'pitrufquen';

  void update(String location) => state = location;
}

final currentLocationProvider =
    NotifierProvider<CurrentLocationNotifier, String>(
  CurrentLocationNotifier.new,
);

class CurrentLocationNameNotifier extends Notifier<String> {
  @override
  String build() => 'Pitrufquén';

  void update(String name) => state = name;
}

final currentLocationNameProvider =
    NotifierProvider<CurrentLocationNameNotifier, String>(
  CurrentLocationNameNotifier.new,
);

final currentWeatherProvider = FutureProvider.family<Weather, String>((
  ref,
  location,
) {
  final weatherRepository = ref.watch(weatherRepositoryProvider);

  return weatherRepository.getNowWeather(location: location);
});
