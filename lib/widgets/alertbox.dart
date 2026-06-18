// import 'package:flutter/material.dart';
// import 'package:weather_app_using_api/model/pagemodel.dart';
// import 'package:weather_app_using_api/service/service.dart';
// import 'package:weather_app_using_api/theme/appcolors.dart';
// import 'package:weather_app_using_api/widgets/alertbox.dart' hide SkyColors;

// class MyHomepage extends StatefulWidget {
//   final String cityName;
//   const MyHomepage({super.key, required this.cityName});

//   @override
//   State<MyHomepage> createState() => _MyHomepageState();
// }

// class _MyHomepageState extends State<MyHomepage> {
//   ApiService apiService = ApiService();
//   final TextEditingController cityController = TextEditingController();
//   bool isLoading = true;
//   late Pagemodel weather;
  
//   String currentCity = '';

//   Future<void> fetchWeather(String cityName) async {
//     try {
//       setState(() => isLoading = true);
      
//       weather = await apiService.searchCity(cityName);
//       currentCity = cityName;

//       if (!mounted) return;

//       setState(() => isLoading = false);
//     } catch (e) {
//       debugPrint("Weather Error: $e");
//       if (mounted) {
//         setState(() => isLoading = false);
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
//         );
//       }
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     currentCity = widget.cityName;
//     fetchWeather(widget.cityName);
//   }

//   @override
//   void dispose() {
//     cityController.dispose();
//     super.dispose();
//   }

//   /// Map weather ID to condition for gradient
//   WeatherCondition _getWeatherCondition(int? weatherId) {
//     if (weatherId == null) return WeatherCondition.clear;
    
//     if (weatherId >= 200 && weatherId < 300) return WeatherCondition.stormy;
//     if (weatherId >= 300 && weatherId < 600) return WeatherCondition.rainy;
//     if (weatherId >= 600 && weatherId < 700) return WeatherCondition.snowy;
//     if (weatherId >= 700 && weatherId < 800) return WeatherCondition.cloudy;
//     if (weatherId == 800) return WeatherCondition.clear;
//     return WeatherCondition.cloudy; // 801-804
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: isLoading
//           ? SkyBackground(
//               condition: WeatherCondition.clear,
//               child: const Center(
//                 child: CircularProgressIndicator(color: SkyColors.rainSlate),
//               ),
//             )
//           : SkyBackground(
//               condition: _getWeatherCondition(weather.weatherId),
//               child: SafeArea(
//                 child: SingleChildScrollView(
//                   child: Padding(
//                     padding: const EdgeInsets.all(20),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // ── Location header with search ──
//                         SkyLocationHeader(
//                           city: weather.cityName,
//                           country: weather.country,
//                           onSearchTap: () async {
//                             final location = await showLocationDialog(context);
//                             if (location != null && location.isNotEmpty) {
//                               fetchWeather(location);
//                             }
//                           },
//                         ),
//                         const SizedBox(height: 32),

//                         // ── Temperature hero ──
//                         SkyTempHero(
//                           temperature: weather.temp.round().toString(),
//                           unit: '°C',
//                           feelsLike: 'Feels like ${weather.feelsLike.round()}°',
//                           condition: weather.description,
//                         ),
//                         const SizedBox(height: 32),

//                         // ── Hourly forecast ──
//                         SkyCard(
//                           label: 'Hourly Forecast',
//                           labelFontSize: 13,
//                           padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
//                           child: SingleChildScrollView(
//                             scrollDirection: Axis.horizontal,
//                             child: Row(
//                               children: [
//                                 _hourlyItem(
//                                   time: 'Now',
//                                   icon: Icons.sunny,
//                                   temp: '${weather.temp.round()}°C',
//                                   isActive: true,
//                                 ),
//                                 const SizedBox(width: 12),
//                                 _hourlyItem('3 PM', Icons.wb_sunny, '${(weather.temp - 2).round()}°C'),
//                                 const SizedBox(width: 12),
//                                 _hourlyItem('6 PM', Icons.cloud, '${(weather.temp - 4).round()}°C'),
//                                 const SizedBox(width: 12),
//                                 _hourlyItem('9 PM', Icons.nights_stay, '${(weather.temp - 6).round()}°C'),
//                               ],
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 16),

//                         // ── Weather conditions grid ──
//                         SkyCard(
//                           label: 'Conditions',
//                           labelFontSize: 13,
//                           padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
//                           child: GridView.count(
//                             shrinkWrap: true,
//                             physics: const NeverScrollableScrollPhysics(),
//                             crossAxisCount: 2,
//                             crossAxisSpacing: 12,
//                             mainAxisSpacing: 12,
//                             childAspectRatio: 1.4,
//                             children: [
//                               SkyStatTile(
//                                 label: 'Humidity',
//                                 value: '${weather.humidity}',
//                                 unit: '%',
//                                 icon: Icons.water_drop,
//                                 iconColor: SkyColors.rainSlate,
//                               ),
//                               SkyStatTile(
//                                 label: 'Wind',
//                                 value: '${weather.windSpeed.round()}',
//                                 unit: 'km/h',
//                                 icon: Icons.air,
//                                 iconColor: SkyColors.dayBlue,
//                               ),
//                               SkyStatTile(
//                                 label: 'Pressure',
//                                 value: '${weather.pressure}',
//                                 unit: 'hPa',
//                                 icon: Icons.compress,
//                                 iconColor: SkyColors.sunAmber,
//                               ),
//                               SkyStatTile(
//                                 label: 'Visibility',
//                                 value: '${(weather.visibility / 1000).toStringAsFixed(1)}',
//                                 unit: 'km',
//                                 icon: Icons.visibility,
//                                 iconColor: SkyColors.rainSlate,
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(height: 24),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//     );
//   }
// }

// // ──────────────────────────────────────────────
// //  HOURLY FORECAST ITEM
// // ──────────────────────────────────────────────

// Widget _hourlyItem(
//   String time,
//   IconData icon,
//   String temp, {
//   bool isActive = false,
// }) {
//   return Container(
//     width: 90,
//     padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//     decoration: BoxDecoration(
//       color: isActive
//           ? SkyColors.deepBlue.withOpacity(0.8)
//           : SkyColors.surfaceSecondary,
//       borderRadius: BorderRadius.circular(16),
//       border: Border.all(color: SkyColors.borderLight),
//     ),
//     child: Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Text(
//           time,
//           style: TextStyle(
//             color: isActive ? SkyColors.textOnDark : SkyColors.textPrimary,
//             fontSize: 12,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         const SizedBox(height: 10),
//         Icon(icon, color: SkyColors.sunYellow, size: 30),
//         const SizedBox(height: 10),
//         Text(
//           temp,
//           style: TextStyle(
//             color: isActive ? SkyColors.textOnDark : SkyColors.textPrimary,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ],
//     ),
//   );
// }

// // ──────────────────────────────────────────────
// //  LOCATION SEARCH DIALOG  (moved to separate file)
// // ──────────────────────────────────────────────

// /// Show location search dialog
// Future<String?> showLocationDialog(BuildContext context) {
//   return showDialog<String?>(
//     context: context,
//     builder: (_) => const LocationSearchDialog(),
//     barrierColor: Colors.black26,
//     barrierDismissible: true,
//   );
// }

// class LocationSearchDialog extends StatefulWidget {
//   const LocationSearchDialog({super.key});

//   @override
//   State<LocationSearchDialog> createState() => _LocationSearchDialogState();
// }

// class _LocationSearchDialogState extends State<LocationSearchDialog> {
//   late TextEditingController _controller;
//   bool _isLoading = false;
//   String? _error;

//   @override
//   void initState() {
//     super.initState();
//     _controller = TextEditingController();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   void _handleSearch() async {
//     final input = _controller.text.trim();
//     if (input.isEmpty) {
//       setState(() => _error = 'Please enter a location');
//       return;
//     }

//     setState(() {
//       _isLoading = true;
//       _error = null;
//     });

//     // Simulate API delay
//     await Future.delayed(const Duration(milliseconds: 300));

//     if (mounted) {
//       setState(() => _isLoading = false);
//       Navigator.pop(context, input);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: SkyColors.cloudWhite,
//       elevation: 12,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//       insetPadding: const EdgeInsets.symmetric(horizontal: 24),
//       child: Padding(
//         padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             // ── Header ──
//             Row(
//               children: [
//                 const Icon(Icons.location_on_rounded, size: 24, color: SkyColors.dayBlue),
//                 const SizedBox(width: 12),
//                 const Expanded(
//                   child: Text(
//                     'Change Location',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: SkyColors.textPrimary,
//                       letterSpacing: -0.2,
//                     ),
//                   ),
//                 ),
//                 GestureDetector(
//                   onTap: () => Navigator.pop(context),
//                   child: const Icon(Icons.close_rounded, size: 20, color: SkyColors.textMid),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             const Text(
//               'Enter city name',
//               style: TextStyle(fontSize: 13, color: SkyColors.textMid, height: 1.5),
//             ),
//             const SizedBox(height: 20),

//             // ── TextField ──
//             TextField(
//               controller: _controller,
//               enabled: !_isLoading,
//               decoration: InputDecoration(
//                 hintText: 'e.g. London, Tokyo, Mumbai',
//                 hintStyle: const TextStyle(color: SkyColors.textHint, fontSize: 13),
//                 prefixIcon: const Icon(Icons.search_rounded, color: SkyColors.dayBlue, size: 20),
//                 suffixIcon: _controller.text.isNotEmpty
//                     ? GestureDetector(
//                         onTap: () {
//                           _controller.clear();
//                           setState(() => _error = null);
//                         },
//                         child: const Icon(Icons.clear_rounded, color: SkyColors.textMid, size: 18),
//                       )
//                     : null,
//                 filled: true,
//                 fillColor: SkyColors.surfaceTertiary,
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: const BorderSide(color: SkyColors.borderLight),
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: const BorderSide(color: SkyColors.borderLight, width: 1),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: const BorderSide(color: SkyColors.dayBlue, width: 2),
//                 ),
//                 contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//                 isDense: true,
//               ),
//               style: const TextStyle(color: SkyColors.textPrimary, fontSize: 15, fontWeight: FontWeight.w500),
//               textInputAction: TextInputAction.search,
//               onChanged: (_) => setState(() {}),
//               onSubmitted: (_) => _handleSearch(),
//             ),

//             // ── Error message ──
//             if (_error != null) ...[
//               const SizedBox(height: 12),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFFFEBEE),
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: const Color(0xFFFFCDD2), width: 1),
//                 ),
//                 child: Row(
//                   children: [
//                     const Icon(Icons.error_outline_rounded, size: 16, color: Color(0xFFE53935)),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: Text(
//                         _error!,
//                         style: const TextStyle(fontSize: 12, color: Color(0xFFE53935)),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],

//             const SizedBox(height: 24),

//             // ── Buttons ──
//             Row(
//               children: [
//                 Expanded(
//                   child: OutlinedButton(
//                     onPressed: _isLoading ? null : () => Navigator.pop(context),
//                     style: OutlinedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 12),
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                       side: const BorderSide(color: SkyColors.borderMid, width: 1),
//                     ),
//                     child: const Text(
//                       'Cancel',
//                       style: TextStyle(
//                         fontSize: 15,
//                         fontWeight: FontWeight.w600,
//                         color: SkyColors.textPrimary,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: FilledButton(
//                     onPressed: _isLoading ? null : _handleSearch,
//                     style: FilledButton.styleFrom(
//                       backgroundColor: SkyColors.dayBlue,
//                       disabledBackgroundColor: SkyColors.surfaceTertiary,
//                       padding: const EdgeInsets.symmetric(vertical: 12),
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                     ),
//                     child: _isLoading
//                         ? const SizedBox(
//                             height: 18,
//                             width: 18,
//                             child: CircularProgressIndicator(
//                               strokeWidth: 2,
//                               valueColor: AlwaysStoppedAnimation<Color>(SkyColors.cloudWhite),
//                             ),
//                           )
//                         : const Text(
//                             'Search',
//                             style: TextStyle(
//                               fontSize: 15,
//                               fontWeight: FontWeight.w600,
//                               color: SkyColors.cloudWhite,
//                             ),
//                           ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }