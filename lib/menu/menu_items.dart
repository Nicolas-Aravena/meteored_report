import 'package:flutter/material.dart';

class MenuItem{
  final String title;
  final String subTitle;
  final String link;
  final IconData icon;

  const MenuItem({
    required this.title,
    required this.subTitle,
    required this.link,
    required this.icon,

  });
}


const appMenuItems = <MenuItem> [

    MenuItem(
    title: 'temperatura', 
    subTitle: 'temperatura', 
    link: "/temperature", 
    icon: Icons.wb_sunny_outlined
    ),

  MenuItem(
    title: 'viento', 
    subTitle: 'viento', 
    link: "/wind", 
    icon: Icons.wind_power_outlined
    ),

  MenuItem(
    title: 'humedad', 
    subTitle: 'humedad', 
    link: "/humidity", 
    icon: Icons.water_outlined
    ),

  MenuItem(
    title: 'tiempo dias', 
    subTitle: 'tiempo de los siguientes dias', 
    link: "/time_days", 
    icon: Icons.calendar_month_outlined
    ),


];