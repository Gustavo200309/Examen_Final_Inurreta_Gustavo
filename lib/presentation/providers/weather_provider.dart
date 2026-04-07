import 'package:flutter/foundation.dart';

import '../../data/local/local_storage_service.dart';
import '../../data/models/city.dart';
import '../../data/models/weather.dart';
import '../../data/repositories/weather_repository.dart';

class WeatherProvider extends ChangeNotifier {
  WeatherProvider({
    required WeatherRepository repository,
    required LocalStorageService storage,
  })  : _repository = repository,
        _storage = storage;

  final WeatherRepository _repository;
  final LocalStorageService _storage;

  bool _isLoading = false;
  String? _errorMessage;
  CityWeather? _selectedWeather;
  List<City> _searchResults = const [];
  List<City> _favorites = const [];
  List<City> _recentCities = const [];
  int _currentTab = 0;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  CityWeather? get selectedWeather => _selectedWeather;
  List<City> get searchResults => _searchResults;
  List<City> get favorites => _favorites;
  List<City> get recentCities => _recentCities;
  int get currentTab => _currentTab;

  bool isFavorite(City city) => _favorites.contains(city);

  Future<void> initialize() async {
    _favorites = await _storage.readFavorites();
    _recentCities = await _storage.readRecent();
    notifyListeners();
  }

  void setCurrentTab(int index) {
    _currentTab = index;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> searchCity(String query) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      final results = await _repository.searchCities(query);
      if (results.isEmpty) {
        _searchResults = const [];
        _errorMessage = 'No se encontraron ciudades para "$query".';
      } else {
        _searchResults = results;
      }
    } catch (e) {
      _errorMessage = 'Error al buscar ciudad: $e';
      _searchResults = const [];
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadWeather(City city, {bool addToRecent = true}) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      _selectedWeather = await _repository.getCityWeather(city);
      if (addToRecent) {
        await _saveRecentCity(city);
      }
    } catch (e) {
      _errorMessage = 'Error al cargar clima: $e';
    } finally {
      _setLoading(false);
    }
  }

  Future<void> toggleFavorite(City city) async {
    final mutable = _favorites.toList();
    if (mutable.contains(city)) {
      mutable.remove(city);
    } else {
      mutable.insert(0, city);
    }

    _favorites = mutable;
    await _storage.saveFavorites(_favorites);
    notifyListeners();
  }

  Future<void> _saveRecentCity(City city) async {
    final mutable = _recentCities.toList();
    mutable.remove(city);
    mutable.insert(0, city);
    if (mutable.length > 10) {
      mutable.removeRange(10, mutable.length);
    }

    _recentCities = mutable;
    await _storage.saveRecent(_recentCities);
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
