import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/city.dart';

class LocalStorageService {
  static const _favoritesKey = 'favorite_cities';
  static const _recentKey = 'recent_cities';

  Future<List<City>> readFavorites() => _readCityList(_favoritesKey);

  Future<List<City>> readRecent() => _readCityList(_recentKey);

  Future<void> saveFavorites(List<City> cities) => _saveCityList(_favoritesKey, cities);

  Future<void> saveRecent(List<City> cities) => _saveCityList(_recentKey, cities);

  Future<List<City>> _readCityList(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw == null || raw.isEmpty) {
      return const [];
    }

    final parsed = jsonDecode(raw) as List<dynamic>;
    return parsed
        .whereType<Map<String, dynamic>>()
        .map(City.fromJson)
        .toList();
  }

  Future<void> _saveCityList(String key, List<City> cities) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(cities.map((city) => city.toJson()).toList());
    await prefs.setString(key, encoded);
  }
}
