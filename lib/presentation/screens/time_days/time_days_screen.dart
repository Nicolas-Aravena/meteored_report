import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meteored_report/config/helpers/weather_icon_mapper.dart';

import '../../providers/providers.dart';

class TimeDaysScreen extends StatelessWidget {
  static const String name = 'time_days_screen';

  const TimeDaysScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('time_days_screen')),
      body: const _WeatherCard(),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.arrow_back_ios_new_rounded),
        onPressed: () {
          context.pop();
        },
      ),
    );
  }
}

class _WeatherCard extends ConsumerWidget {
  const _WeatherCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherAsync = ref.watch(currentWeatherProvider('pitrufquen'));

    return weatherAsync.when(
      data: (weather) => ExpansionTile(
        title: const Text('Clima Pitrufquen'),
        subtitle: Text(weather.conditions),
        children: [
          ListTile(
            //leading: const Icon(Icons.thermostat),
            leading: Icon(WeatherIconMapper.getIcon(weather.icon)),
            title: const Text('Temperatura'),
            subtitle: Text('${weather.temperature.toStringAsFixed(1)} C'),
          ),
          ListTile(
            leading: const Icon(Icons.air),
            title: const Text('Viento'),
            subtitle: Text('${weather.windSpeed.toStringAsFixed(1)} km/h'),
          ),
          ListTile(
            leading: const Icon(Icons.water_drop),
            title: const Text('Humedad'),
            subtitle: Text('${weather.humidity.toStringAsFixed(0)}%'),
          ),
        ],
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text('No se pudo cargar el clima: $error'),
        ),
      ),
    );
  }
}
