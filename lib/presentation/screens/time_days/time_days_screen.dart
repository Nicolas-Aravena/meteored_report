import 'package:flutter/material.dart';

class TimeDaysScreen extends StatelessWidget {

  static const String name = 'time_days_screen';

  const TimeDaysScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Temperature Screen'),
      ),
      body: const Placeholder(),
    );
  }
}