import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/city.dart';
import '../models/weather.dart';

class WeatherApiService {
  static const _geoBaseUrl = 'https://geocoding-api.open-meteo.com/v1/search';
  static const _weatherBaseUrl = 'https://api.open-meteo.com/v1/forecast';

  final http.Client _client;

  WeatherApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<City>> searchCities(String query) async {
    final uri = Uri.parse(
      '$_geoBaseUrl?name=${Uri.encodeQueryComponent(query)}&count=8&language=es&format=json',
    );

    final response = await _client.get(uri);
    if (response.statusCode != 200) {
      throw Exception('No se pudo consultar ciudades. Codigo ${response.statusCode}.');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final rawResults = data['results'];
    if (rawResults is! List) {
      return const [];
    }

    return rawResults
        .whereType<Map<String, dynamic>>()
        .map(City.fromApiJson)
        .toList();
  }

  Future<CityWeather> fetchWeatherByCity(City city) async {
    final uri = Uri.parse(
      '$_weatherBaseUrl?latitude=${city.latitude}&longitude=${city.longitude}&current=temperature_2m,apparent_temperature,relative_humidity_2m,wind_speed_10m,weather_code&daily=temperature_2m_max,temperature_2m_min,weather_code&timezone=auto',
    );

    final response = await _client.get(uri);
    if (response.statusCode != 200) {
      throw Exception('No se pudo obtener el clima. Codigo ${response.statusCode}.');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final currentData = data['current'] as Map<String, dynamic>?;
    final dailyData = data['daily'] as Map<String, dynamic>?;

    if (currentData == null || dailyData == null) {
      throw Exception('La respuesta del servicio no contiene datos suficientes.');
    }

    final current = CurrentWeather(
      temperature: (currentData['temperature_2m'] as num).toDouble(),
      feelsLike: (currentData['apparent_temperature'] as num).toDouble(),
      humidity: (currentData['relative_humidity_2m'] as num).toInt(),
      windSpeed: (currentData['wind_speed_10m'] as num).toDouble(),
      weatherCode: (currentData['weather_code'] as num).toInt(),
    );

    final dates = (dailyData['time'] as List).cast<String>();
    final minTemps = (dailyData['temperature_2m_min'] as List).cast<num>();
    final maxTemps = (dailyData['temperature_2m_max'] as List).cast<num>();
    final codes = (dailyData['weather_code'] as List).cast<num>();

    final forecast = <DailyForecast>[];
    for (var i = 0; i < dates.length; i++) {
      forecast.add(
        DailyForecast(
          date: DateTime.parse(dates[i]),
          minTemp: minTemps[i].toDouble(),
          maxTemp: maxTemps[i].toDouble(),
          weatherCode: codes[i].toInt(),
        ),
      );
    }

    return CityWeather(city: city, current: current, forecast: forecast);
  }
}
