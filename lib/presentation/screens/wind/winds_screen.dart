import 'package:flutter/material.dart';

class WindsScreen extends StatelessWidget {

  static const String name = 'winds_screen';

  const WindsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wind Screen'),
      ),
      body: const Placeholder(),
    );
  }
}

