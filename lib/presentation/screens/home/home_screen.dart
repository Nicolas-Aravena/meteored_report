import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meteored_report/domain/entities/weather.dart';
import 'package:meteored_report/presentation/providers/weather/weather_providers.dart';
import 'package:meteored_report/presentation/widgets/side_menu.dart';

class HomeScreen extends ConsumerWidget {
  static const String name = 'home_screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scaffoldKey = GlobalKey<ScaffoldState>();
    final weatherAsync = ref.watch(currentWeatherProvider('pitrufquen'));

    return weatherAsync.when(
      data: (weather) => Scaffold(
        key: scaffoldKey,

        appBar: AppBar(title: const Text('Pitrufquén')),

        drawer: SideMenu(scaffoldKey: scaffoldKey),

        body: Stack(
          children: [
            Scrollbar(
              thumbVisibility: true,
              thickness: 4,
              radius: const Radius.circular(20),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    children: [
                      // CARD PRINCIPAL
                      Card(
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: Padding(
                          padding: const EdgeInsets.all(16),

                          child: Column(
                            children: [
                              // TITULO
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  //Text('Despejado',
                                  Text(
                                    weather.conditions,
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  Text(
                                    '5:29 PM',
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  Text(
                                    '18 MAY',
                                    style: TextStyle(fontSize: 20),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 20),

                              // ICONO + TEMPERATURA
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  const Icon(
                                    Icons.wb_sunny,
                                    size: 90,
                                    color: Colors.orange,
                                  ),

                                  Text(
                                    '${weather.temperature.toStringAsFixed(1)} C°',
                                    style: const TextStyle(
                                      fontSize: 70,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 20),

                              // MIN MAX
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.grey),
                                      ),

                                      child: Column(
                                        children: [
                                          Text('Max'),
                                          SizedBox(height: 5),
                                          Text(
                                            '${weather.dailyForecast.first.tempMax.toStringAsFixed(1)} C°',
                                            style: TextStyle(fontSize: 22),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.grey),
                                      ),
                                      child: Column(
                                        children: [
                                          Text('Min'),
                                          SizedBox(height: 5),
                                          Text(
                                            '${weather.dailyForecast.first.tempMin.toStringAsFixed(1)} C°',
                                            style: TextStyle(fontSize: 22),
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
                      ),

                      const SizedBox(height: 20),

                      // PRONOSTICO HORAS
                      HourlyForecastCard(
                        hourlyForecast: weather.hourlyForecast,
                      ),
                      const SizedBox(height: 20),

                      ListView.separated(
                        shrinkWrap: true,

                        physics: const NeverScrollableScrollPhysics(),

                        itemCount: weather.dailyForecast.length,

                        separatorBuilder: (_, __) => const SizedBox(height: 12),

                        itemBuilder: (context, index) {
                          final day = weather.dailyForecast[index];

                          return ForecastItem(
                            day: _getDayName(index, _formatShortDate(day.date)),

                            date: _formatShortDate(day.date),

                            icon: _getWeatherIcon(day.conditions),

                            max: '${day.tempMax.toInt()}°',

                            min: '${day.tempMin.toInt()}°',

                            wind: day.windSpeed.toStringAsFixed(1),

                            humidity: day.humidity.toString(),
                          );
                        },
                      ),

                      /*
              // PRONOSTICO DIAS
              const ForecastItem(
                day: 'Hoy',
                date: '18 MAY',
                icon: Icons.wb_sunny,
                max: '16°',
                min: '0°',
                wind: '15.2',
                humidity: '36',
              ),

              const SizedBox(height: 12),

            */
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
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

//=====================================
// WIDGET HORAS
//=====================================

class HourlyForecastCard extends StatefulWidget {
  final List<HourlyWeather> hourlyForecast;

  const HourlyForecastCard({super.key, required this.hourlyForecast});

  @override
  State<HourlyForecastCard> createState() => _HourlyForecastCardState();
}

class _HourlyForecastCardState extends State<HourlyForecastCard> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Por horas',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 130,
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: ListView.builder(
                      controller: _scrollController,
                      scrollDirection: Axis.horizontal,
                      itemCount: widget.hourlyForecast.length,

                      itemBuilder: (context, index) {
                        final hourWeather = widget.hourlyForecast[index];

                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),

                          child: HourItem(
                            hour: _formatSimpleHour(hourWeather.time),

                            icon: _getWeatherIcon(hourWeather.conditions),

                            temp: '${hourWeather.temperature.toInt()}\u00B0',
                          ),
                        );
                      },
                    ),
                  ),

                  AnimatedBuilder(
                    animation: _scrollController,
                    builder: (context, _) {
                      final positionReady =
                          _scrollController.hasClients &&
                          _scrollController.position.hasContentDimensions;
                      final maxScroll = positionReady
                          ? _scrollController.position.maxScrollExtent
                          : 0.0;
                      final offset = positionReady
                          ? _scrollController.offset.clamp(0.0, maxScroll)
                          : 0.0;
                      final progress = maxScroll == 0
                          ? 0.0
                          : offset / maxScroll;

                      return Stack(
                        children: [
                          if (offset > 0)
                            Positioned(
                              left: 0,
                              top: 0,
                              bottom: 20,
                              child: _SideShade(
                                alignment: Alignment.centerLeft,
                              ),
                            ),

                          if (offset < maxScroll)
                            Positioned(
                              right: 0,
                              top: 0,
                              bottom: 20,
                              child: _SideShade(
                                alignment: Alignment.centerRight,
                              ),
                            ),

                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: _HourScrollIndicator(progress: progress),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SideShade extends StatelessWidget {
  final Alignment alignment;

  const _SideShade({required this.alignment});

  @override
  Widget build(BuildContext context) {
    final isLeft = alignment == Alignment.centerLeft;

    return IgnorePointer(
      child: Container(
        width: 34,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: isLeft ? Alignment.centerLeft : Alignment.centerRight,
            end: isLeft ? Alignment.centerRight : Alignment.centerLeft,
            colors: const [Color(0x26000000), Colors.transparent],
          ),
        ),
      ),
    );
  }
}

class _HourScrollIndicator extends StatelessWidget {
  final double progress;

  const _HourScrollIndicator({required this.progress});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const barWidth = 6.0;
        final left = (constraints.maxWidth - barWidth) * progress;

        return SizedBox(
          height: 18,
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              Center(
                child: Container(
                  height: 3,
                  decoration: BoxDecoration(
                    color: Colors.black12,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              Positioned(
                left: left,
                child: Container(
                  width: barWidth,
                  height: 18,
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class HourItem extends StatelessWidget {
  final String hour;
  final IconData icon;
  final String temp;

  const HourItem({
    super.key,
    required this.hour,
    required this.icon,
    required this.temp,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(hour),
        const SizedBox(height: 8),

        Icon(icon, size: 32),

        const SizedBox(height: 8),

        Text(temp, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}

//=====================================
// WIDGET PRONOSTICO DIAS
//=====================================

class ForecastItem extends StatelessWidget {
  final String day;
  final String date;
  final IconData icon;
  final String max;
  final String min;
  final String wind;
  final String humidity;

  const ForecastItem({
    super.key,
    required this.day,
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
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Row(
          children: [
            // DIA
            SizedBox(
              width: 95,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    day,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(date),
                ],
              ),
            ),

            // ICONO
            Expanded(
              flex: 1,

              child: Icon(icon, size: 40, color: Colors.orange),
            ),

            // TEMPERATURAS
            Expanded(
              flex: 2,

              child: Text(
                '$max / $min',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // VIENTO
            Expanded(
              flex: 2,

              child: Text(
                '$wind km/h',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // HUMEDAD
            Expanded(
              flex: 1,

              child: Column(
                children: [
                  const Icon(Icons.water_drop, size: 20, color: Colors.blue),

                  const SizedBox(height: 4),

                  Text(
                    '$humidity%',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//asigna un icono dependiendo el dato que trae la hora
String _formatSimpleHour(String time) {
  final parts = time.split(':');
  final hour = int.tryParse(parts.first);

  if (hour == null) return time;

  final minute = parts.length > 1 ? int.tryParse(parts[1]) ?? 0 : 0;
  final simpleHour = hour % 12 == 0 ? 12 : hour % 12;
  final period = hour < 12 ? 'am' : 'pm';
  final simpleMinute = minute.toString().padLeft(2, '0');

  return '$simpleHour:$simpleMinute$period';
}

IconData _getWeatherIcon(String condition) {
  final text = condition.toLowerCase();

  if (text.contains('rain')) {
    return Icons.water_drop;
  }

  if (text.contains('cloud')) {
    return Icons.cloud;
  }

  if (text.contains('storm')) {
    return Icons.thunderstorm;
  }

  if (text.contains('clear')) {
    return Icons.wb_sunny;
  }

  return Icons.wb_cloudy;
}

//asigna el nombre del dia dependiendo del dia actual
String _getDayName(int index, String date) {
  switch (index) {
    case 0:
      return 'Hoy';

    case 1:
      return 'Mañana';

    case 2:
      return 'Miércoles';

    case 3:
      return 'Jueves';

    case 4:
      return 'Viernes';

    case 5:
      return 'Sábado';

    case 6:
      return 'Domingo';

    default:
      return date;
  }
}

String _formatShortDate(String date) {
  final parts = date.split('-');

  final month = int.parse(parts[1]);
  final day = parts[2];

  const months = [
    '',
    'ENE',
    'FEB',
    'MAR',
    'ABR',
    'MAY',
    'JUN',
    'JUL',
    'AGO',
    'SEP',
    'OCT',
    'NOV',
    'DIC',
  ];

  return '$day ${months[month]}';
}
