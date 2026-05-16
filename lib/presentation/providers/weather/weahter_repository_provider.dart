

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meteored_report/infrastructure/datasources/datasource_visual_crossing.dart';
import 'package:meteored_report/infrastructure/repositories/weather_repository_impl.dart';

final  weatherRepositoryProvider = Provider((ref) {
  return WeatherRepositoryImpl(DatasourceVisualCrossing());
});