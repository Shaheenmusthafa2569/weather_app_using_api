import 'package:flutter/material.dart';

import 'package:weather_app_using_api/view/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // theme: SkyTheme.light,
      // themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
      home: Mysplashscreen(),
    );
  }
}
