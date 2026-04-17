class WeatherResponse {
  String? name;
  MainRes? main;
  List<WeatherRes>? weather;
  WindRes? wind;
  int? cod;

  WeatherResponse({this.name, this.main, this.weather, this.wind, this.cod});

  WeatherResponse.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    main = json['main'] != null ? MainRes.fromJson(json['main']) : null;
    if (json['weather'] != null) {
      weather = <WeatherRes>[];
      json['weather'].forEach((v) {
        weather!.add(WeatherRes.fromJson(v));
      });
    }
    wind = json['wind'] != null ? WindRes.fromJson(json['wind']) : null;
    cod = json['cod'];
  }
}

class MainRes {
  double? temp;
  int? humidity;

  MainRes({this.temp, this.humidity});

  MainRes.fromJson(Map<String, dynamic> json) {
    temp = json['temp']?.toDouble();
    humidity = json['humidity'];
  }
}

class WeatherRes {
  String? description;
  String? icon;

  WeatherRes({this.description, this.icon});

  WeatherRes.fromJson(Map<String, dynamic> json) {
    description = json['description'];
    icon = json['icon'];
  }
}

class WindRes {
  double? speed;
  WindRes({this.speed});

  WindRes.fromJson(Map<String, dynamic> json) {
    speed = json['speed']?.toDouble();
  }
}