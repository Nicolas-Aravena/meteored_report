import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meteored_report/presentation/providers/weather/weather_providers.dart';
import 'package:meteored_report/presentation/widgets/hourly_forecast_card.dart';
import 'package:meteored_report/presentation/widgets/side_menu.dart';

class HomeScreen extends ConsumerWidget {
  static const String name = 'home_screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scaffoldKey = GlobalKey<ScaffoldState>();
    final currentLocation = ref.watch(currentLocationProvider);
    final currentLocationName = ref.watch(currentLocationNameProvider);
    final weatherAsync = ref.watch(currentWeatherProvider(currentLocation));

    return weatherAsync.when(
      data: (weather) => Scaffold(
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
                                    formatShortDate(weather.dailyForecast.first.date),
                                    style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 20),

                              // ICONO + TEMPERATURA
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Icon(
                                    getWeatherIcon(weather.conditions, icon: weather.icon),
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
                                        borderRadius: BorderRadius.circular(12),
                                      ),

                                      child: Column(
                                        children: [
                                          Text('MAX'),
                                          SizedBox(height: 5),
                                          Text(
                                            '${weather.dailyForecast.first.tempMax.toStringAsFixed(1)} C°',
                                            style: TextStyle(
                                              fontSize: 22,
                                              fontWeight: FontWeight.bold,),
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
                                          Text('MIN'),
                                          SizedBox(height: 5),
                                          Text(
                                            '${weather.dailyForecast.first.tempMin.toStringAsFixed(1)} C°',
                                            style: TextStyle(
                                              fontSize: 22, 
                                              fontWeight: FontWeight.bold,),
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
                            day: getDayName(index, formatShortDate(day.date)),

                            date: formatShortDate(day.date),

                            icon: getWeatherIcon(day.conditions, icon: day.icon),

                            max: '${day.tempMax.toInt()}°',

                            min: '${day.tempMin.toInt()}°',

                            wind: day.windSpeed.toStringAsFixed(1),

                            humidity: day.humidity.toString(),

                            onTapArrow: () => context.push('/time_days/$index'),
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
  final VoidCallback? onTapArrow;

  const ForecastItem({
    super.key,
    required this.day,
    required this.date,
    required this.icon,
    required this.max,
    required this.min,
    required this.wind,
    required this.humidity,
    this.onTapArrow,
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

            // Icono para cambio de pantalla
            Expanded(
            flex: 1,
            child: Column(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_forward_ios_rounded),
                  onPressed: onTapArrow,
                ),
                const SizedBox(height: 4),
              ],
            ),
          ),
          
          ],
        ),
      ),
    );
  }
}


