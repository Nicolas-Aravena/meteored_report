import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meteored_report/presentation/providers/weather/weather_providers.dart';
import 'package:meteored_report/presentation/widgets/hourly_forecast_card.dart';
import 'package:meteored_report/presentation/widgets/side_menu.dart';

class TimeDaysScreen extends ConsumerWidget {
  static const String name = 'time_days_screen';
  final int dayIndex;

  const TimeDaysScreen({super.key, required this.dayIndex});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scaffoldKey = GlobalKey<ScaffoldState>();
    final weatherAsync = ref.watch(currentWeatherProvider('pitrufquen'));

    return weatherAsync.when(
      data: (weather) {
        final day = weather.dailyForecast[dayIndex];

        return Scaffold(
          key: scaffoldKey,
          appBar: AppBar(title: const Text('Pitrufquén')),
          drawer: SideMenu(scaffoldKey: scaffoldKey),
          body: Stack(
            children: [
              SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _DayDetailCard(
                          dayName: getDayName(dayIndex, formatShortDate(day.date)),
                          date: formatShortDate(day.date),
                          icon: getWeatherIcon(day.conditions),
                          max: '${day.tempMax.toInt()}°',
                          min: '${day.tempMin.toInt()}°',
                          wind: '${day.windSpeed.toStringAsFixed(1)} km/h',
                          humidity: '${day.humidity.toInt()}%',
                        ),
                        const SizedBox(height: 20),
                        HourlyForecastCard(
                          hourlyForecast: weather.hourlyForecast,
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            child: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () {
              context.go('/');
            },
          ),
        );
      },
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

class _DayDetailCard extends StatelessWidget {
  final String dayName;
  final String date;
  final IconData icon;
  final String max;
  final String min;
  final String wind;
  final String humidity;

  const _DayDetailCard({
    required this.dayName,
    required this.date,
    required this.icon,
    required this.max,
    required this.min,
    required this.wind,
    required this.humidity,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  dayName,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  date,
                  style: const TextStyle(fontSize: 20),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 80, color: Colors.orange),
                const SizedBox(width: 32),
                Text(
                  '$max / $min',
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.air, size: 24, color: Colors.grey),
                        const SizedBox(height: 4),
                        const Text(
                          'Viento',
                          style: TextStyle(fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          wind,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.water_drop, size: 24, color: Colors.blue),
                        const SizedBox(height: 4),
                        const Text(
                          'Humedad',
                          style: TextStyle(fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          humidity,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


