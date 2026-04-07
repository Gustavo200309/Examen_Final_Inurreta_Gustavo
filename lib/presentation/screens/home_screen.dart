import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models/city.dart';
import '../providers/weather_provider.dart';
import '../widgets/city_tile.dart';
import '../widgets/weather_overview_card.dart';
import 'city_weather_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submitSearch(BuildContext context) async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final provider = context.read<WeatherProvider>();
    await provider.searchCity(_controller.text.trim());
  }

  Future<void> _openCity(BuildContext context, City city) async {
    await context.read<WeatherProvider>().loadWeather(city);
    if (!context.mounted) {
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => CityWeatherScreen(city: city),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherProvider>(
      builder: (context, provider, _) {
        return Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF0A2F52), Color(0xFF072544), Color(0xFF041C35)],
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _controller,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: 'Buscar ciudad',
                          hintText: 'Ej. Campeche, Mexico',
                          prefixIcon: Icon(Icons.search, color: Colors.white70),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Ingresa una ciudad.';
                          }
                          if (value.trim().length < 2) {
                            return 'Escribe al menos 2 caracteres.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF2EA8E6),
                            foregroundColor: Colors.white,
                          ),
                          onPressed: provider.isLoading ? null : () => _submitSearch(context),
                          icon: const Icon(Icons.cloud_outlined),
                          label: const Text('Consultar clima'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                if (provider.isLoading) const Center(child: CircularProgressIndicator(color: Colors.white)),
                if (provider.errorMessage != null) ...[
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF641E33),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        const Icon(Icons.error_outline, color: Colors.white),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            provider.errorMessage!,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                if (provider.selectedWeather != null) ...[
                  WeatherOverviewCard(weather: provider.selectedWeather!),
                  const SizedBox(height: 10),
                  ForecastList(forecast: provider.selectedWeather!.forecast),
                  const SizedBox(height: 14),
                ],
                if (provider.searchResults.isNotEmpty) ...[
                  Text('Resultados', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  ...provider.searchResults.map((city) {
                    return CityTile(
                      city: city,
                      isFavorite: provider.isFavorite(city),
                      onFavorite: () => provider.toggleFavorite(city),
                      onTap: () => _openCity(context, city),
                    );
                  }),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
