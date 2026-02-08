import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class WeatherModel {
  final double temp;
  final String main;
  final int humidity;
  final int pressure;
  final double windSpeed;
  final List<HourlyForecast> hourly;

  WeatherModel({
    required this.temp,
    required this.main,
    required this.humidity,
    required this.pressure,
    required this.windSpeed,
    required this.hourly,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      temp: json["list"][0]['main']['temp'],
      humidity: json["list"][0]['main']['humidity'],
      pressure: json["list"][0]['main']['pressure'],
      main: json["list"][0]['weather'][0]['main'],
      windSpeed: json["list"][0]['wind']['speed'],

      hourly: json['list']
          // .sublist(1, 38)
          .map<HourlyForecast>((item) => HourlyForecast.fromJson(item))
          .toList(),
    );
  }
}

class HourlyForecast {
  final DateTime time;
  final double temp;
  final List<Weather> weather;

  HourlyForecast({
    required this.time,
    required this.temp,
    required this.weather,
  });
  factory HourlyForecast.fromJson(Map<String, dynamic> json) {
    return HourlyForecast(
      time: DateTime.parse(json['dt_txt']),
      temp: (json['main']['temp'] as num).toDouble(),
      weather: json['weather']
          .map<Weather>((item) => Weather.fromJson(item))
          .toList(),
    );
  }
}

class Weather {
  final int id;
  final IconsX main;

  Weather({required this.id, required this.main});

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(id: json['id'], main: IconsX.fromKey(json['main']));
  }
}

enum IconsX {
  sunny('Sunny', Icons.sunny),
  cloudy('Clouds', Icons.cloud),
  rainy('Rain', Icons.ramen_dining),
  clear('Clear', Icons.clean_hands);

  final String key;
  final IconData icon;

  const IconsX(this.key, this.icon);

  static IconsX fromKey(String key) {
    return IconsX.values.firstWhere(
      (element) => element.key == key,
      orElse: () => IconsX.sunny,
    );
  }
}

extension IconsXExtension on IconsX {
  bool get isSunny => this == IconsX.sunny;
  bool get isCloudy => this == IconsX.cloudy;
  bool get isRainy => this == IconsX.rainy;
  bool get isClear => this == IconsX.clear;
}
