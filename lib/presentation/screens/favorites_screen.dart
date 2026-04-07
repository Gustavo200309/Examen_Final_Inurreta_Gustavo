import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models/city.dart';
import '../providers/weather_provider.dart';
import '../widgets/city_tile.dart';
import 'city_weather_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  Future<void> _openCity(BuildContext context, City city) async {
    await context.read<WeatherProvider>().loadWeather(city);
    if (!context.mounted) {
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => CityWeatherScreen(city: city)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherProvider>(
      builder: (context, provider, _) {
        if (provider.favorites.isEmpty) {
          return const Center(
            child: Text('No tienes ciudades favoritas aun.'),
          );
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: provider.favorites.map((city) {
            return CityTile(
              city: city,
              isFavorite: true,
              onFavorite: () => provider.toggleFavorite(city),
              onTap: () => _openCity(context, city),
            );
          }).toList(),
        );
      },
    );
  }
}
