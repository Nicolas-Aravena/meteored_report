import 'package:flutter/material.dart';

class SlideInfo {

  final String title;
  final String caption;
  final String imageUrl;

  SlideInfo(this.title, this.caption, this.imageUrl);
}

final slides = <SlideInfo> [

  SlideInfo('Ingresar la ubicacion', 'Se debe de ingresar la ubicacion', 'assets/images/1.png'),
  SlideInfo('Ingresar la ubicacion', 'Se debe de ingresar la ubicacion', 'assets/images/2.png'),
  SlideInfo('Ingresar la ubicacion', 'Se debe de ingresar la ubicacion', 'assets/images/3.png'),

];

class AppTutorialScreen extends StatelessWidget {

  static const name = 'app_tutorial_screen';

  const AppTutorialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: PageView(
        physics: const BouncingScrollPhysics(),
        children: slides.map((slideData) => _Slide(
          title: slideData.title, 
          caption: slideData.caption, 
          imageUrl: slideData.imageUrl
          )).toList()
      ),
    );
  }
}

class _Slide extends StatelessWidget {

    final String title;
  final String caption;
  final String imageUrl;

  const _Slide({
    required this.title, 
    required this.caption, 
    required this.imageUrl
    });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}