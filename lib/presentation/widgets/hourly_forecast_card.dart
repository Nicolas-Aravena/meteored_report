import 'package:flutter/material.dart';
import 'package:meteored_report/domain/entities/weather.dart';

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
                  Scrollbar(
                      controller: _scrollController,
                      thumbVisibility: true,
                      thickness: 6,
                      radius: const Radius.circular(20),
                      child: ListView.builder(
                        controller: _scrollController,
                        scrollDirection: Axis.horizontal,
                        itemCount: widget.hourlyForecast.length,
                        itemBuilder: (context, index) {
                          final hourWeather = widget.hourlyForecast[index];

                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: HourItem(
                              hour: formatSimpleHour(hourWeather.time),
                              icon: getWeatherIcon(hourWeather.conditions, icon: hourWeather.icon),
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
                          // Positioned(
                          //   left: 0,
                          //   right: 0,
                          //   bottom: 0,
                          //   child: _HourScrollIndicator(progress: progress),
                          // ),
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

String formatSimpleHour(String time) {
  final parts = time.split(':');
  final hour = int.tryParse(parts.first);

  if (hour == null) return time;

  final minute = parts.length > 1 ? int.tryParse(parts[1]) ?? 0 : 0;
  final simpleHour = hour % 12 == 0 ? 12 : hour % 12;
  final period = hour < 12 ? 'am' : 'pm';
  final simpleMinute = minute.toString().padLeft(2, '0');

  return '$simpleHour:$simpleMinute$period';
}

IconData getWeatherIcon(String conditions, {String? icon}) {
  debugPrint('getWeatherIcon -> conditions: "$conditions", icon: "$icon"');

  if (icon != null) {
    final i = icon.toLowerCase();
    switch (i) {
      case 'clear-day':
      case 'clear-night':
        return Icons.wb_sunny;
      case 'cloudy':
      case 'partly-cloudy-day':
      case 'partly-cloudy-night':
        return Icons.cloud;
      case 'rain':
      case 'drizzle':
      case 'showers-day':
      case 'showers-night':
        return Icons.water_drop;
      case 'thunder-rain':
      case 'thunder-showers-day':
      case 'thunder-showers-night':
        return Icons.thunderstorm;
      case 'snow':
      case 'snow-showers-day':
      case 'snow-showers-night':
        return Icons.ac_unit;
      case 'fog':
        return Icons.foggy;
      case 'wind':
        return Icons.air;
    }
  }

  final text = conditions.toLowerCase();
  if (text.contains('rain') || text.contains('drizzle')) {
    return Icons.water_drop;
  }
  if (text.contains('cloud') || text.contains('overcast') || text.contains('cloudy') || text.contains('nublado')) {
    return Icons.cloud;
  }
  if (text.contains('storm') || text.contains('thunder') || text.contains('tormenta')) {
    return Icons.thunderstorm;
  }
  if (text.contains('clear') || text.contains('sunny') || text.contains('soleado') || text.contains('despej')) {
    return Icons.wb_sunny;
  }
  if (text.contains('snow') || text.contains('nieve') || text.contains('ice') || text.contains('sleet') || text.contains('hielo')) {
    return Icons.ac_unit;
  }
  if (text.contains('fog') || text.contains('mist') || text.contains('neblina') || text.contains('bruma')) {
    return Icons.foggy;
  }
  if (text.contains('wind') || text.contains('viento')) {
    return Icons.air;
  }

  return Icons.wb_cloudy;
}

String getDayName(int index, String date) {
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

String formatShortDate(String date) {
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
