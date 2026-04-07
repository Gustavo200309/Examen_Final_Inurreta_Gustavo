import '../models/city.dart';
import '../models/weather.dart';
import '../services/weather_api_service.dart';

class WeatherRepository {
  WeatherRepository(this._apiService);

  final WeatherApiService _apiService;

  Future<List<City>> searchCities(String query) {
    return _apiService.searchCities(query);
  }

  Future<CityWeather> getCityWeather(City city) {
    return _apiService.fetchWeatherByCity(city);
  }
}
