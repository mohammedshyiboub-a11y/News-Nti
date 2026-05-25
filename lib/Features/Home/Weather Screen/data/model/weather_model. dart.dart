class WeatherModel {
  final String cityName;
  final String country;
  final double temp;
  final double feelsLike;
  final String condition;
  final String description;
  final double fahrenheit;
  final int pressure;
  final int humidity;
  final double windSpeed;

  WeatherModel({
    required this.cityName,
    required this.country,
    required this.temp,
    required this.feelsLike,
    required this.condition,
    required this.description,
    required this.fahrenheit,
    required this.pressure,
    required this.humidity,
    required this.windSpeed,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final temp = (json['main']['temp'] as num).toDouble();

    return WeatherModel(
      cityName: json['name'] ?? '',
      country: json['sys']['country'] ?? '',
      temp: temp,
      feelsLike: (json['main']['feels_like'] as num).toDouble(),
      condition: json['weather'][0]['main'] ?? '',
      description: json['weather'][0]['description'] ?? '',
      fahrenheit: (temp * 9 / 5) + 32,
      pressure: (json['main']['pressure'] as num).toInt(),
      humidity: (json['main']['humidity'] as num).toInt(),
      windSpeed: (json['wind']['speed'] as num).toDouble(),
    );
  }
}