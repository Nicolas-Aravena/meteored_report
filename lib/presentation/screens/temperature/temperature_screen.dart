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
      body: ExpansionTile(
        title: const Text('Clima Pitrufquen'),
        subtitle: const Text('Detalles'),
        children: const [

          ListTile(
            leading: Icon(Icons.thermostat),
            title: Text('Temperatura'),
            subtitle: Text('22°C'),
          ),

          ListTile(
            leading: Icon(Icons.air),
            title: Text('Viento'),
            subtitle: Text('15 km/h'),
          ),

          ListTile(
            leading: Icon(Icons.water_drop),
            title: Text('Humedad'),
            subtitle: Text('60%'),
          ),

        ],
      ),
            
      floatingActionButton: FloatingActionButton(
      child: Icon(Icons.arrow_back_ios_new_rounded),
      onPressed: (){
        context.pop();
        }
      ),
    );
  }
}