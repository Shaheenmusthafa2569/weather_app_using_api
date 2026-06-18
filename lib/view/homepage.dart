import 'package:flutter/material.dart';
import 'package:weather_app_using_api/model/pagemodel.dart';
import 'package:weather_app_using_api/service/service.dart';
import 'package:weather_app_using_api/theme/appcolors.dart';
import 'package:weather_app_using_api/widgets/alertbox.dart' hide SkyColors;

class MyHomepage extends StatefulWidget {
  final String cityName;
  const MyHomepage({super.key, required this.cityName});

  @override
  State<MyHomepage> createState() => _MyHomepageState();
}

class _MyHomepageState extends State<MyHomepage> {
  ApiService apiService = ApiService();
  final TextEditingController cityController = TextEditingController();
  bool isLoading = true;
  bool _isLoading = false;
  String? _error;
  late Pagemodel weather;
  late TextEditingController _controller;
  void _handleSearch() async {
    final input = _controller.text.trim();
    if (input.isEmpty) {
      setState(() => _error = 'Please enter a location');
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });

    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 300));

    if (mounted) {
      setState(() => _isLoading = false);
      Navigator.pop(context, input);
    }
  }

  Future<void> fetchWeather() async {
    try {
      weather = await apiService.searchCity(widget.cityName);

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Weather Error: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    fetchWeather();
    _controller = TextEditingController();
  }

  WeatherCondition getWeatherCondition(int id) {
    if (id >= 200 && id <= 232) {
      return WeatherCondition.stormy;
    }

    if (id >= 300 && id <= 531) {
      return WeatherCondition.rainy;
    }

    if (id >= 600 && id <= 622) {
      return WeatherCondition.snowy;
    }

    if (id >= 701 && id <= 781) {
      return WeatherCondition.cloudy;
    }

    if (id == 800) {
      return WeatherCondition.clear;
    }

    if (id >= 801 && id <= 804) {
      return WeatherCondition.cloudy;
    }

    return WeatherCondition.clear;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? SkyBackground(
              condition: WeatherCondition.clear,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: SkyColors.surfacePrimary),
                  ],
                ),
              ),
            )
          : SkyBackground(
              condition: getWeatherCondition(weather.weatherId),
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsetsGeometry.all(8),
                    child: Column(
                      children: [
                        SkyLocationHeader(
                          city: weather.cityName,
                          country: weather.country,
                          onSearchTap: () async {
                            final city = await showDialog<String>(
                              context: context,
                              builder: (context) {
                                return Dialog(
                                  backgroundColor: SkyColors.cloudWhite,
                                  elevation: 12,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                  insetPadding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsetsGeometry.fromLTRB(
                                      24,
                                      28,
                                      24,
                                      24,
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.location_on_rounded,
                                              size: 24,
                                              color: SkyColors.dayBlue,
                                            ),
                                            const SizedBox(width: 12),
                                            const Expanded(
                                              child: Text(
                                                'Change Location',
                                                style: TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w600,
                                                  color: SkyColors.textPrimary,
                                                  letterSpacing: -0.2,
                                                ),
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () =>
                                                  Navigator.pop(context),
                                              child: const Icon(
                                                Icons.close_rounded,
                                                size: 20,
                                                color: SkyColors.textSecondary,
                                              ),
                                            ),
                                          ],
                                        ),

                                        const SizedBox(height: 16),
                                        const Text(
                                          'Enter city name',
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: SkyColors.textSecondary,
                                            height: 1.5,
                                          ),
                                        ),
                                        const SizedBox(height: 20),
                                        TextField(
                                          controller: _controller,
                                          enabled: !_isLoading,
                                          decoration: InputDecoration(
                                            hintText:
                                                'e.g. London, Tokyo, Mumbai',
                                            hintStyle: const TextStyle(
                                              color: SkyColors.textHint,
                                              fontSize: 13,
                                            ),
                                            prefixIcon: const Icon(
                                              Icons.search_rounded,
                                              color: SkyColors.dayBlue,
                                              size: 20,
                                            ),
                                            suffixIcon:
                                                _controller.text.isNotEmpty
                                                ? GestureDetector(
                                                    onTap: () {
                                                      _controller.clear();
                                                      setState(
                                                        () => _error = null,
                                                      );
                                                    },
                                                    child: const Icon(
                                                      Icons.clear_rounded,
                                                      color: SkyColors
                                                          .textSecondary,
                                                      size: 18,
                                                    ),
                                                  )
                                                : null,
                                            filled: true,
                                            fillColor:
                                                SkyColors.surfaceTertiary,
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              borderSide: const BorderSide(
                                                color: SkyColors.borderLight,
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              borderSide: const BorderSide(
                                                color: SkyColors.borderLight,
                                                width: 1,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              borderSide: const BorderSide(
                                                color: SkyColors.dayBlue,
                                                width: 2,
                                              ),
                                            ),
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                  horizontal: 16,
                                                  vertical: 14,
                                                ),
                                            isDense: true,
                                          ),
                                          style: const TextStyle(
                                            color: SkyColors.textPrimary,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          textInputAction:
                                              TextInputAction.search,
                                          onChanged: (_) => setState(() {}),
                                          onSubmitted: (_) => _handleSearch(),
                                        ),
                                        if (_error != null) ...[
                                          const SizedBox(height: 12),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 8,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFFFEBEE),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                color: const Color(0xFFFFCDD2),
                                                width: 1,
                                              ),
                                            ),
                                            child: Row(
                                              children: [
                                                const Icon(
                                                  Icons.error_outline_rounded,
                                                  size: 16,
                                                  color: Color(0xFFE53935),
                                                ),
                                                const SizedBox(width: 8),
                                                Expanded(
                                                  child: Text(
                                                    _error!,
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                      color: Color(0xFFE53935),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                        const SizedBox(height: 24),

                                        // ── Buttons ──
                                        Row(
                                          children: [
                                            Expanded(
                                              child: OutlinedButton(
                                                onPressed: _isLoading
                                                    ? null
                                                    : () => Navigator.pop(
                                                        context,
                                                      ),
                                                style: OutlinedButton.styleFrom(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 12,
                                                      ),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12,
                                                        ),
                                                  ),
                                                  side: const BorderSide(
                                                    color:
                                                        SkyColors.borderMedium,
                                                    width: 1,
                                                  ),
                                                ),
                                                child: const Text(
                                                  'Cancel',
                                                  style: TextStyle(
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.w600,
                                                    color:
                                                        SkyColors.textPrimary,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            Expanded(
                                              child: FilledButton(
                                                onPressed: _isLoading
                                                    ? null
                                                    : _handleSearch,
                                                style: FilledButton.styleFrom(
                                                  backgroundColor:
                                                      SkyColors.dayBlue,
                                                  disabledBackgroundColor:
                                                      SkyColors.surfaceTertiary,
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 12,
                                                      ),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12,
                                                        ),
                                                  ),
                                                ),
                                                child: _isLoading
                                                    ? const SizedBox(
                                                        height: 18,
                                                        width: 18,
                                                        child: CircularProgressIndicator(
                                                          strokeWidth: 2,
                                                          valueColor:
                                                              AlwaysStoppedAnimation<
                                                                Color
                                                              >(
                                                                SkyColors
                                                                    .cloudWhite,
                                                              ),
                                                        ),
                                                      )
                                                    : const Text(
                                                        'Search',
                                                        style: TextStyle(
                                                          fontSize: 15,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: SkyColors
                                                              .cloudWhite,
                                                        ),
                                                      ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                            if (city != null && city.isNotEmpty) {
                              setState(() {
                                isLoading = true;
                              });

                              weather = await apiService.searchCity(city);

                              setState(() {
                                isLoading = false;
                              });
                            }
                          },
                        ),
                        SizedBox(height: 25),
                        SkyTempHero(
                          temperature: weather.temp.round().toString(),
                          unit: "°C",
                          feelsLike: "Feels Like ${weather.feelsLike.round()}°",
                          condition: weather.description,
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SkyCard(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            label: "Hourly Forecast",
                            labelFontSize: 15,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  _hourlyItem(
                                    isActive: true,
                                    "Now",
                                    Icons.sunny,
                                    "${weather.temp.round()}°C",
                                  ),

                                  const SizedBox(width: 12),

                                  _hourlyItem("3 PM", Icons.cloud, "31°C"),

                                  const SizedBox(width: 12),

                                  _hourlyItem("6 PM", Icons.wb_cloudy, "29°C"),

                                  const SizedBox(width: 12),

                                  _hourlyItem(
                                    "9 PM",
                                    Icons.nights_stay,
                                    "26°C",
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SkyCard(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            label: "Conditions",
                            labelFontSize: 15,
                            child: Column(
                              children: [
                                GridView.count(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 1.4,
                                  children: [
                                    SkyStatTile(
                                      label: "Humidity",
                                      value: weather.humidity.toString(),
                                      unit: "%",
                                      icon: Icons.water_drop,
                                      iconColor: SkyColors.dayBlue,
                                    ),
                                    // SkyCard(
                                    //   labelIcon: Icons.water_drop,
                                    //   labelIconColor: SkyColors.deepBlue,
                                    //   label: "Humidity",
                                    //   crossAxisAlignment:
                                    //       CrossAxisAlignment.start,
                                    //   child: Column(children: [Text("45%")]),
                                    // ),
                                    SkyStatTile(
                                      unit: "km/h",
                                      label: "Wind",
                                      value: (weather.windSpeed * 3.6)
                                          .toStringAsFixed(1),
                                      icon: Icons.air,
                                    ),
                                    // SkyCard(
                                    //   labelIcon: Icons.air,
                                    //   label: "Wind",
                                    //   crossAxisAlignment:
                                    //       CrossAxisAlignment.start,
                                    //   child: Column(children: [Text("45%")]),
                                    // ),
                                    SkyStatTile(
                                      label: "Pressure",
                                      value: weather.pressure.toString(),
                                      unit: "hPa",
                                      icon: Icons.speed,
                                    ),

                                    // SkyCard(
                                    //   labelIcon: Icons.sunny,
                                    //   labelIconColor: SkyColors.sunAmber,
                                    //   label: "UV index",
                                    //   crossAxisAlignment:
                                    //       CrossAxisAlignment.start,
                                    //   child: Column(children: [Text("45%")]),
                                    // ),
                                    SkyStatTile(
                                      iconColor: SkyColors.stormGray,
                                      label: "Visibility",
                                      value: (weather.visibility! / 1000)
                                          .toStringAsFixed(1),
                                      unit: "km",
                                      icon: Icons.visibility,
                                    ),
                                    // SkyCard(
                                    //   labelIcon: Icons.visibility,
                                    //   labelIconColor: SkyColors.rainSlate,
                                    //   label: "visibility",
                                    //   crossAxisAlignment:
                                    //       CrossAxisAlignment.start,
                                    //   child: Column(children: [Text("45%")]),
                                    // ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}

Widget _hourlyItem(
  String time,
  IconData icon,
  String temp, {
  bool isActive = false,
}) {
  return Container(
    width: 90,
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
    decoration: BoxDecoration(
      color: isActive
          ? SkyColors.deepBlue.withOpacity(0.8)
          : SkyColors.surfaceSecondary,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: SkyColors.borderLight),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          time,
          style: TextStyle(
            color: isActive ? SkyColors.textOnDark : SkyColors.textPrimary,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 10),

        Icon(icon, color: SkyColors.sunYellow, size: 30),

        const SizedBox(height: 10),

        Text(
          temp,
          style: TextStyle(
            color: isActive ? SkyColors.textOnDark : SkyColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}
