import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SearchLocationScreen extends StatelessWidget {

  static const String name = 'Search_screen';

  const SearchLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('saved location'),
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