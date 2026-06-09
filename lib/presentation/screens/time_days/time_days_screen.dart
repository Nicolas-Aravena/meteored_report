import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meteored_report/domain/entities/weather.dart';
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
                          icon: getWeatherIcon(day.conditions, icon: day.icon),
                          max: '${day.tempMax.toStringAsFixed(1)} C°',
                          min: '${day.tempMin.toStringAsFixed(1)} C°',
                          wind: '${day.windSpeed.toStringAsFixed(1)} km/h',
                          humidity: '${day.humidity.toInt()}%',
                        ),
                        const SizedBox(height: 20),
                        /*
                        HourlyForecastCard(
                          hourlyForecast: day.hours,
                        ),
                        */
                        const SizedBox(height: 20),
                        _ExtraDataCard(day: day),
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
                /*
                Text(
                  TimeOfDay.now().format(context),
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                */
                Text(
                  date,
                  style: const TextStyle(fontSize: 20,fontWeight: FontWeight.bold,),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(child: Icon(icon, size: 80, color: Colors.orange)),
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
                        const Text(
                          'MAX',
                          style: TextStyle(fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          max,
                          style: const TextStyle(
                            fontSize: 22,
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
                        const Text(
                          'MIN',
                          style: TextStyle(fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          min,
                          style: const TextStyle(
                            fontSize: 22,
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

class _ExtraDataCard extends StatelessWidget {
  final DailyWeather day;

  const _ExtraDataCard({required this.day});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                'Datos adicionales',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _InfoContainer(
                  icon: Icons.thermostat,
                  label: 'Viento',
                  value: '${day.windSpeed.toStringAsFixed(1)} km/h',
                ),
                _InfoContainer(
                  icon: Icons.thermostat,
                  label: 'Humedad',
                  value: '${day.humidity.toInt()}%',
                ),
                _InfoContainer(
                  icon: Icons.thermostat,
                  label: 'Temp. promedio',
                  value: '${day.temperature.toStringAsFixed(1)}°',
                ),
                _InfoContainer(
                  icon: Icons.thermostat,
                  label: 'Sensación térmica',
                  value: '${day.feelsLike.toStringAsFixed(1)}°',
                ),
                _InfoContainer(
                  icon: Icons.thermostat,
                  label: 'Sensación max',
                  value: '${day.feelsLikeMax.toStringAsFixed(1)}°',
                ),
                _InfoContainer(
                  icon: Icons.thermostat,
                  label: 'Sensación min',
                  value: '${day.feelsLikeMin.toStringAsFixed(1)}°',
                ),
                _InfoContainer(
                  icon: Icons.water,
                  label: 'Punto de rocío',
                  value: '${day.dewPoint.toStringAsFixed(1)}°',
                ),
                _InfoContainer(
                  icon: Icons.air,
                  label: 'Ráfaga viento',
                  value: '${day.windGust.toStringAsFixed(1)} km/h',
                ),
                _InfoContainer(
                  icon: Icons.speed,
                  label: 'Presión',
                  value: '${day.pressure.toStringAsFixed(0)} hPa',
                ),
                _InfoContainer(
                  icon: Icons.cloud,
                  label: 'Cobertura nubes',
                  value: '${day.cloudCover.toStringAsFixed(0)}%',
                ),
                _InfoContainer(
                  icon: Icons.visibility,
                  label: 'Visibilidad',
                  value: '${day.visibility.toStringAsFixed(1)} km',
                ),
                _InfoContainer(
                  icon: Icons.wb_sunny,
                  label: 'Índice UV',
                  value: day.uvIndex.toStringAsFixed(1),
                ),
                _InfoContainer(
                  icon: Icons.water_drop,
                  label: 'Precipitación',
                  value: '${day.precipitation.toStringAsFixed(1)} mm',
                ),
                _InfoContainer(
                  icon: Icons.percent,
                  label: 'Prob. lluvia',
                  value: '${day.precipitationProb.toStringAsFixed(0)}%',
                ),
                _InfoContainer(
                  icon: Icons.dark_mode,
                  label: 'Fase lunar',
                  value: _moonPhaseName(day.moonPhase),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _moonPhaseName(double phase) {
    if (phase == 0 || phase == 1) return 'Luna nueva';
    if (phase < 0.25) return 'Luna creciente';
    if (phase == 0.25) return 'Cuarto creciente';
    if (phase < 0.5) return 'Gibosa creciente';
    if (phase == 0.5) return 'Luna llena';
    if (phase < 0.75) return 'Gibosa menguante';
    if (phase == 0.75) return 'Cuarto menguante';
    return 'Luna menguante';
  }
}

class _InfoContainer extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoContainer({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: (MediaQuery.of(context).size.width - 100) / 2,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, size: 30, color: Colors.grey),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 15),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

