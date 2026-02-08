import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as https;
import 'package:weather_app/secrets.dart';
import 'package:weather_app/weather/whether_model.dart';

class Repo {
  Future<WeatherModel> getWeather() async {
    try {
      String cityName = "London";
      final url = Uri.parse(
        'https://api.openweathermap.org/data/2.5/forecast?q=$cityName&APPID=$apiKey',
      );

      final response = await https.get(url);

      if (response.statusCode != 200) {
        log(response.statusCode.toString());
        throw Exception("Failed to load weather");
      }

      final body = jsonDecode(response.body);

      return WeatherModel.fromJson(body);
    } catch (e, s) {
      log(e.toString(), stackTrace: s);
      rethrow;
    }
  }
}
