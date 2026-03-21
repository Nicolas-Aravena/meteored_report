import 'package:flutter/material.dart';

class HumidityScreen extends StatelessWidget {

  static const String name = 'humidity_screen';
  
  const HumidityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Humidity Screen'),
      ),
      body: const Placeholder(),
    );
  }
}