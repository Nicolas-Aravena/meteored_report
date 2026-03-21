import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
      floatingActionButton: FloatingActionButton(
      child: Icon(Icons.arrow_back_ios_new_rounded),
      onPressed: (){
        context.pop();
        }
      ),
    );
  }
}