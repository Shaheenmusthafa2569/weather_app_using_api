import 'package:flutter/material.dart';
import 'package:weather_app_using_api/theme/appcolors.dart';
import 'package:weather_app_using_api/view/location_selection.dart';

class Mysplashscreen extends StatefulWidget {
  const Mysplashscreen({super.key});

  @override
  State<Mysplashscreen> createState() => _MysplashscreenState();
}

class _MysplashscreenState extends State<Mysplashscreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MyLocationSelection()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyBackground(
        condition: WeatherCondition.clear,
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Icon(Icons.cloud, size: 80, color: SkyColors.deepBlue),

              SizedBox(height: 20),

              Text(
                "Weather App",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: SkyColors.textPrimary,
                ),
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}
