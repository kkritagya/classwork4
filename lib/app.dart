import 'package:classwork4/screen/dashboard_screen.dart';
import 'package:classwork4/themes/theme_data.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bottom Screen',
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
      home: const DashboardScreen(),
    );
  }
}