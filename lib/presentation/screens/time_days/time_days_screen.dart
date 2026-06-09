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
    final currentLocation = ref.watch(currentLocationProvider);
    final currentLocationName = ref.watch(currentLocationNameProvider);
    final weatherAsync = ref.watch(currentWeatherProvider(currentLocation));

    return weatherAsync.when(
      data: (weather) {
        final day = weather.dailyForecast[dayIndex];

        return Scaffold(
          key: scaffoldKey,
          appBar: AppBar(title: Text(currentLocationName)),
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
                        
                        HourlyForecastCard(
                          hourlyForecast: day.hours,
                        ),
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

class _InfoItem {
  final IconData icon;
  final String label;
  final String value;
  const _InfoItem(this.icon, this.label, this.value);
}

class _ExtraDataCard extends StatefulWidget {
  final DailyWeather day;

  const _ExtraDataCard({required this.day});

  @override
  State<_ExtraDataCard> createState() => _ExtraDataCardState();
}

class _ExtraDataCardState extends State<_ExtraDataCard> {
  late List<_InfoItem> _items;
  late List<int> _pairOrder;

  @override
  void initState() {
    super.initState();
    _items = _buildInfoItems(widget.day);
    _pairOrder = List.generate((_items.length + 1) ~/ 2, (i) => i);
  }

  List<_InfoItem> _buildInfoItems(DailyWeather day) {
    return [
      _InfoItem(Icons.air, 'Viento', '${day.windSpeed.toStringAsFixed(1)} km/h'),
      _InfoItem(Icons.air, 'Ráfaga viento', '${day.windGust.toStringAsFixed(1)} km/h'),
      _InfoItem(Icons.water_drop, 'Humedad', '${day.humidity.toInt()}%'),
      _InfoItem(Icons.water, 'Punto de rocío', '${day.dewPoint.toStringAsFixed(1)}°'),
      _InfoItem(Icons.thermostat, 'Temp. promedio', '${day.temperature.toStringAsFixed(1)}°'),
      _InfoItem(Icons.thermostat, 'Sensación térmica', '${day.feelsLike.toStringAsFixed(1)}°'),
      _InfoItem(Icons.thermostat, 'Sensación max', '${day.feelsLikeMax.toStringAsFixed(1)}°'),
      _InfoItem(Icons.thermostat, 'Sensación min', '${day.feelsLikeMin.toStringAsFixed(1)}°'),
      _InfoItem(Icons.speed, 'Presión', '${day.pressure.toStringAsFixed(0)} hPa'),
      _InfoItem(Icons.cloud, 'Cobertura nubes', '${day.cloudCover.toStringAsFixed(0)}%'),
      _InfoItem(Icons.visibility, 'Visibilidad', '${day.visibility.toStringAsFixed(1)} km'),
      _InfoItem(Icons.wb_sunny, 'Índice UV', day.uvIndex.toStringAsFixed(1)),
      _InfoItem(Icons.water_drop, 'Precipitación', '${day.precipitation.toStringAsFixed(1)} mm'),
      _InfoItem(Icons.percent, 'Prob. lluvia', '${day.precipitationProb.toStringAsFixed(0)}%'),
      _InfoItem(Icons.dark_mode, 'Fase lunar', _moonPhaseName(day.moonPhase)),
    ];
  }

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
            ReorderableListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              buildDefaultDragHandles: false,
              itemCount: _pairOrder.length,
              onReorder: (oldIndex, newIndex) {
                setState(() {
                  if (newIndex > oldIndex) newIndex--;
                  final item = _pairOrder.removeAt(oldIndex);
                  _pairOrder.insert(newIndex, item);
                });
              },
              itemBuilder: (context, index) {
                final pairIdx = _pairOrder[index];
                final firstIdx = pairIdx * 2;
                final secondIdx = firstIdx + 1;
                final hasSecond = secondIdx < _items.length;

                return Padding(
                  key: ValueKey(pairIdx),
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      ReorderableDragStartListener(
                        index: index,
                        child: const Padding(
                          padding: EdgeInsets.only(right: 4),
                          child: Icon(Icons.drag_indicator, color: Colors.grey),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: _InfoContainer(
                          icon: _items[firstIdx].icon,
                          label: _items[firstIdx].label,
                          value: _items[firstIdx].value,
                        ),
                      ),
                      if (hasSecond) ...[
                        const SizedBox(width: 12),
                        Expanded(
                          child: _InfoContainer(
                            icon: _items[secondIdx].icon,
                            label: _items[secondIdx].label,
                            value: _items[secondIdx].value,
                          ),
                        ),
                      ] else
                        const Expanded(child: SizedBox()),
                    ],
                  ),
                );
              },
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
