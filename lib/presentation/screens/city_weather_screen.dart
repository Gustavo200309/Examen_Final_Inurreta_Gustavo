import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models/city.dart';
import '../providers/weather_provider.dart';
import '../widgets/weather_overview_card.dart';

class CityWeatherScreen extends StatefulWidget {
  const CityWeatherScreen({super.key, required this.city});

  final City city;

  @override
  State<CityWeatherScreen> createState() => _CityWeatherScreenState();
}

class _CityWeatherScreenState extends State<CityWeatherScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WeatherProvider>().loadWeather(widget.city, addToRecent: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.city.name),
      ),
      body: Consumer<WeatherProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading && provider.selectedWeather == null) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.errorMessage != null && provider.selectedWeather == null) {
            return Center(child: Text(provider.errorMessage!));
          }

          final weather = provider.selectedWeather;
          if (weather == null) {
            return const Center(child: Text('No hay informacion disponible.'));
          }

          return Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF0A2F52), Color(0xFF072544), Color(0xFF041C35)],
              ),
            ),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                WeatherOverviewCard(weather: weather),
                const SizedBox(height: 12),
                ForecastList(forecast: weather.forecast),
              ],
            ),
          );
        },
      ),
    );
  }
}
