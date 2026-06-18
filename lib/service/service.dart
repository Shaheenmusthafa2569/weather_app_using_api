import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:weather_app_using_api/model/pagemodel.dart';

class ApiService {
  Future<Pagemodel> searchCity(String query) async {
    final response = await http.get(
      Uri.parse(
        "http://api.openweathermap.org/data/2.5/weather?q=$query&appid=1019474a277a9bc85e95e7e7ae234b72&units=metric",
      ),
    );
    if (response.statusCode == 200) {
      final decodedata = jsonDecode(response.body);
      return Pagemodel.fromJson(decodedata);
    } else {
      throw Exception("Try again");
    }
  }
}
