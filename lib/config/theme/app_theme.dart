import 'package:flutter/material.dart';



class AppColor {
  final String name;
  final Color color;

  const AppColor(this.name, this.color);
}

const colorList = <AppColor>[
  AppColor('Blue', Colors.blue),
  AppColor('Teal', Colors.teal),
  AppColor('Green', Colors.green),
  AppColor('Red', Colors.red),
  AppColor('Purple', Colors.purple),
  AppColor('Deep Purple', Colors.deepPurple),
  AppColor('Orange', Colors.orange),
  AppColor('Pink', Colors.pink),
  AppColor('Pink Accent', Colors.pinkAccent),  
  //AppColor('kabeli Seleccion', Color(0xFF7D0E8E)),
  //AppColor('kabeli', Color(0xFF07ba18)),
];

class AppTheme {
  final int selectedColor;
  final bool isDarkmode;

  AppTheme({
    this.selectedColor = 0,
    this.isDarkmode = false,
  }): assert(selectedColor >= 0, 'Selected color must be greater then 0'),
      assert(selectedColor < colorList.length, 
      'Selected color must be less or equal than ${colorList.length - 1}');


  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    brightness: isDarkmode ? Brightness.dark : Brightness.light,
    colorSchemeSeed: colorList[selectedColor].color,
  ) ;

  //AppTheme copyWith() =>  AppTheme();

}