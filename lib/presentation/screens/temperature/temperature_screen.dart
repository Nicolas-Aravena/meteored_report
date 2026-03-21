import 'package:flutter/material.dart';

class TemperatureScreen extends StatelessWidget {

  static const String name = 'temperature_screen';

  const TemperatureScreen({super.key});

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