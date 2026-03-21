import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
      floatingActionButton: FloatingActionButton(
      child: Icon(Icons.arrow_back_ios_new_rounded),
      onPressed: (){
        context.pop();
        }
      ),
    );
  }
}