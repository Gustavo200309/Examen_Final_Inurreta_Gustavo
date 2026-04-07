import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models/city.dart';
import '../providers/weather_provider.dart';
import '../widgets/city_tile.dart';
import 'city_weather_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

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
        if (provider.recentCities.isEmpty) {
          return const Center(
            child: Text('Aun no hay consultas recientes.'),
          );
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: provider.recentCities.map((city) {
            return CityTile(
              city: city,
              isFavorite: provider.isFavorite(city),
              onFavorite: () => provider.toggleFavorite(city),
              onTap: () => _openCity(context, city),
            );
          }).toList(),
        );
      },
    );
  }
}
