class Pagemodel {
  final String description;
  final double temp;
  final double feelsLike;
  final int pressure;
  final int humidity;
  final double grndLevel;
  final String cityName;
  final double windSpeed;
  final String icon;
  final int? visibility;
  final int? sunrise;
  final int? sunset;
  final String country;
  final int weatherId;

  Pagemodel({
    required this.description,
    required this.temp,
    required this.feelsLike,
    required this.cityName,
    required this.grndLevel,
    required this.humidity,
    required this.pressure,
    required this.windSpeed,
    required this.icon,
    this.visibility,
    this.sunrise,
    this.sunset,
    required this.weatherId,
    required this.country,
  });

  factory Pagemodel.fromJson(Map<String, dynamic> json) {
    return Pagemodel(
      description: json['weather'][0]['description'],
      weatherId: json['weather'][0]['id'],
      icon: json['weather'][0]['icon'],
      temp: (json['main']['temp'] as num).toDouble(),
      feelsLike: (json['main']['feels_like'] as num).toDouble(),
      pressure: (json['main']['pressure']),
      humidity: (json['main']['humidity']),
      grndLevel: (json['main']['grnd_level'] ?? 0).toDouble(),
      windSpeed: (json['wind']['speed'] as num).toDouble(),
      country: json['sys']['country'],
      sunrise: json['sys']['sunrise'],
      sunset: json['sys']['sunset'],
      visibility: json['visibility'],
      cityName: json['name'],
    );
  }
}
