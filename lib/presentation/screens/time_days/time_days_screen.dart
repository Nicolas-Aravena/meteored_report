import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
      floatingActionButton: FloatingActionButton(
      child: Icon(Icons.arrow_back_ios_new_rounded),
      onPressed: (){
        context.pop();
        }
      ),
    );
  }
}