import 'package:flutter/material.dart';
import 'package:weather_app_using_api/theme/appcolors.dart';
import 'package:weather_app_using_api/view/homepage.dart';

class MyLocationSelection extends StatefulWidget {
  const MyLocationSelection({super.key});

  @override
  State<MyLocationSelection> createState() => _MyLocationSelectionState();
}

class _MyLocationSelectionState extends State<MyLocationSelection> {
  TextEditingController cityNameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyBackground(
        condition: WeatherCondition.clear,
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Text(
                "Choose Location",
                style: TextStyle(
                  color: SkyColors.textPrimary,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 35),
                child: TextField(
                  textCapitalization: TextCapitalization.sentences,
                  controller: cityNameController,
                  onSubmitted: (value) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            MyHomepage(cityName: cityNameController.text),
                      ),
                    );
                  },
                  decoration: InputDecoration(
                    fillColor: SkyColors.horizonBlue,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusColor: SkyColors.rainSlate,
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: SkyColors.dayBlue),
                    ),
                    hintText: "Enter your city here..",
                  ),
                ),
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}
