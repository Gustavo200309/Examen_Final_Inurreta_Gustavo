import 'city.dart';

class DailyForecast {
  const DailyForecast({
    required this.date,
    required this.minTemp,
    required this.maxTemp,
    required this.weatherCode,
  });

  final DateTime date;
  final double minTemp;
  final double maxTemp;
  final int weatherCode;
}

class CurrentWeather {
  const CurrentWeather({
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.weatherCode,
  });

  final double temperature;
  final double feelsLike;
  final int humidity;
  final double windSpeed;
  final int weatherCode;

  String get summary => weatherCodeToDescription(weatherCode);
}

class CityWeather {
  const CityWeather({
    required this.city,
    required this.current,
    required this.forecast,
  });

  final City city;
  final CurrentWeather current;
  final List<DailyForecast> forecast;
}

String weatherCodeToDescription(int code) {
  switch (code) {
    case 0:
      return 'Despejado';
    case 1:
    case 2:
    case 3:
      return 'Parcialmente nublado';
    case 45:
    case 48:
      return 'Neblina';
    case 51:
    case 53:
    case 55:
      return 'Llovizna';
    case 61:
    case 63:
    case 65:
    case 80:
    case 81:
    case 82:
      return 'Lluvia';
    case 71:
    case 73:
    case 75:
    case 85:
    case 86:
      return 'Nieve';
    case 95:
    case 96:
    case 99:
      return 'Tormenta';
    default:
      return 'Condicion variable';
  }
}
