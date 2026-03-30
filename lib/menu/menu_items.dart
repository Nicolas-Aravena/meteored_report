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
    title: 'Humedad', 
    subTitle: 'humedad', 
    link: "/humidity", 
    icon: Icons.water_outlined
    ),

  MenuItem(
    title: 'ubicacion guardada', 
    subTitle: 'ubicacion', 
    link: "/saved_location", 
    icon: Icons.add
    ),

  MenuItem(
    title: 'Buscar Ubicacion', 
    subTitle: 'search', 
    link: "/search", 
    icon: Icons.search
    ),


  MenuItem(
    title: 'Temperatura', 
    subTitle: 'temperatura', 
    link: "/temperature", 
    icon: Icons.wb_sunny_outlined
    ),

  MenuItem(
    title: 'Tiempo Dias', 
    subTitle: 'tiempo de los siguientes dias', 
    link: "/time_days", 
    icon: Icons.calendar_month_outlined
    ),

  MenuItem(
    title: 'Viento', 
    subTitle: 'viento', 
    link: "/wind", 
    icon: Icons.wind_power_outlined
    ),

  MenuItem(
    title: 'Ajustes', 
    subTitle: 'Asjustes de la aplicacion', 
    link: "/settings_screen", 
    icon: Icons.settings
    ),

    MenuItem(
    title: 'Ajustes', 
    subTitle: 'Asjustes de la aplicacion', 
    link: "/app_tutorial_screen", 
    icon: Icons.tungsten_outlined
    ),


];