import 'package:flutter/material.dart';
import 'package:meteored_report/config/theme/app_theme.dart';
import 'package:meteored_report/presentation/screens/home/home_screen.dart';
import 'package:meteored_report/presentation/screens/humidity/humidity_sceen.dart';
import 'package:meteored_report/presentation/screens/temperature/temperature_screen.dart';
import 'package:meteored_report/presentation/screens/time_days/time_days_screen.dart';
import 'package:meteored_report/presentation/screens/wind/winds_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme(selectedColor: 1).getTheme(),
      home: const HomeScreen(),

      routes: {
        '/temperature': (context) => TemperatureScreen(),
        '/wind': (context) => WindsScreen(),
        '/time_days': (context) => TimeDaysScreen(),
        '/humidity': (context) => HumidityScreen(),

      },
    );
  }
}
