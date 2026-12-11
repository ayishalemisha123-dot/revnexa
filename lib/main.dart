import 'package:flutter/material.dart';
import 'package:revnexa_flutter_app/Homepage.dart';
import 'package:revnexa_flutter_app/prediction_result.dart';
import 'package:revnexa_flutter_app/profile.dart';
import 'package:revnexa_flutter_app/review_analysis.dart';
import 'package:revnexa_flutter_app/splash%20screen/splash_screen.dart';
import 'login.dart';

void main() {
  runApp(const RevnexaApp());
}

class RevnexaApp extends StatelessWidget {
  const RevnexaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Revnexa',
      theme: ThemeData(
        primaryColor: const Color(0xFF006D67),
        scaffoldBackgroundColor: const Color(0xFFF7FAF9),
        fontFamily: 'Roboto',
      ),
      home: SplashScreen(),
    );
  }
}