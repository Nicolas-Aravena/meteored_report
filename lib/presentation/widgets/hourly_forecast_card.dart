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
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Scrollbar(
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
                              icon: getWeatherIcon(hourWeather.conditions),
                              temp: '${hourWeather.temperature.toInt()}\u00B0',
                            ),
                          );
                        },
                      ),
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

IconData getWeatherIcon(String condition) {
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
