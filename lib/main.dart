import 'package:flutter/material.dart';

import 'theme/app_theme.dart';

import 'screens/splash_screen.dart';
 
void main() {

  runApp(const EcotecEcatepecApp());

}
 
class EcotecEcatepecApp extends StatelessWidget {

  const EcotecEcatepecApp({super.key});
 
  @override

  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'Ecotec Ecatepec',

      theme: AppTheme.lightTheme,

      home: const SplashScreen(),

    );

  }

}
 
 