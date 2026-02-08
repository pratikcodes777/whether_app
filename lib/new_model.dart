class WhetherMain {
  final String code;
  final int message;
  final int cnt;
  final List<WeatherItem> list;
  final City city;
  WhetherMain({
    required this.code,
    required this.message,
    required this.cnt,
    required this.list,
    required this.city,
  });

  factory WhetherMain.fromJson(Map<String, dynamic> json) {
    return WhetherMain(
      code: json['cod'],
      message: json['message'],
      cnt: json['cnt'],
      list: json['list'],
      city: City.fromJson(json['city']),
      // city: City(
      //   id: json['city']['id'],
      //   name: json['city']['name'],
      //   coord: Coord(
      //     lat: json['city']['coord']['lat'],
      //     lon: json['city']['coord']['lon'],
      //   ),
      //   country: json['city']['country'],
      //   population: json['city']['population'],
      //   timezone: json['city']['timezone'],
      //   sunrise: json['city']['sunrise'],
      //   sunset: json['city']['sunset'],
      // ),
    );
  }
}

class City {
  final int id;
  final String name;
  final Coord coord;
  final String country;
  final int population;
  final int timezone;
  final int sunrise;
  final int sunset;
  City({
    required this.id,
    required this.name,
    required this.coord,
    required this.country,
    required this.population,
    required this.timezone,
    required this.sunrise,
    required this.sunset,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'],
      name: json['name'],
      coord: Coord(lat: json['coord']['lat'], lon: json['coord']['lon']),
      country: json['country'],
      population: json['population'],
      timezone: json['timezone'],
      sunrise: json['sunrise'],
      sunset: json['sunset'],
    );
  }
}

class Coord {
  final double lat;
  final double lon;
  Coord({required this.lat, required this.lon});

  factory Coord.fromJson(Map<String, dynamic> json) {
    return Coord(lat: json['lat'], lon: json['lon']);
  }
}

class WeatherItem {
  final int dt;
  final MainWeather main;
  final List<WeatherCondition> weather;
  final Clouds clouds;
  final Wind wind;
  final int visibility;
  final double pop;
  final Sys sys;
  final int dtTxt;
  WeatherItem({
    required this.dt,
    required this.main,
    required this.weather,
    required this.clouds,
    required this.wind,
    required this.visibility,
    required this.pop,
    required this.sys,
    required this.dtTxt,
  });

  factory WeatherItem.fromJson(Map<String, dynamic> json) {
    return WeatherItem(
      dt: json['dt'],
      main: MainWeather.fromJson(json['main']),
      weather: json['weather'],
      clouds: Clouds.fromJson(json['clouds']),
      wind: Wind.fromJson(json['wind']),
      visibility: json['visibility'],
      pop: json['pop'],
      sys: Sys.fromJson(json['sys']),
      dtTxt: json['dt_txt'],
    );
  }
}

class MainWeather {
  final double temp;
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final int pressure;
  final int seaLevel;
  final int grndLevel;
  final int humidity;
  final double tempKf;
  MainWeather({
    required this.temp,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.pressure,
    required this.seaLevel,
    required this.grndLevel,
    required this.humidity,
    required this.tempKf,
  });

  factory MainWeather.fromJson(Map<String, dynamic> json) {
    return MainWeather(
      temp: json['temp'],
      feelsLike: json['feels_like'],
      tempMin: json['temp_min'],
      tempMax: json['temp_max'],
      pressure: json['pressure'],
      seaLevel: json['sea_level'],
      grndLevel: json['grnd_level'],
      humidity: json['humidity'],
      tempKf: json['temp_kf'],
    );
  }
}

class Clouds {
  final int all;
  Clouds({required this.all});

  factory Clouds.fromJson(Map<String, dynamic> json) {
    return Clouds(all: json['all']);
  }
}

class Wind {
  final double speed;
  final int deg;
  final double gust;
  Wind({required this.speed, required this.deg, required this.gust});

  factory Wind.fromJson(Map<String, dynamic> json) {
    return Wind(speed: json['speed'], deg: json['deg'], gust: json['gust']);
  }
}

class Sys {
  final String pod;
  Sys({required this.pod});
  factory Sys.fromJson(Map<String, dynamic> json) {
    return Sys(pod: json['pod']);
  }
}

class WeatherCondition {
  final int id;
  final String main;
  final String description;
  final String icon;
  WeatherCondition({
    required this.id,
    required this.main,
    required this.description,
    required this.icon,
  });
  factory WeatherCondition.fromJson(Map<String, dynamic> json) {
    return WeatherCondition(
      id: json['id'],
      main: json['main'],
      description: json['description'],
      icon: json['icon'],
    );
  }
}
