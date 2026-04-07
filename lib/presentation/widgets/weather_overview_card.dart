import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../data/models/weather.dart';

class WeatherOverviewCard extends StatelessWidget {
  const WeatherOverviewCard({super.key, required this.weather});

  final CityWeather weather;

  @override
  Widget build(BuildContext context) {
    final current = weather.current;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1E6A9E), Color(0xFF0F3B63), Color(0xFF082B4A)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black38,
            blurRadius: 14,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            DateFormat('EEEE, d MMM', 'es').format(DateTime.now()),
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 4),
          Text(
            weather.city.fullName,
            style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(_weatherIconForCode(current.weatherCode), color: Colors.white, size: 58),
              const SizedBox(width: 12),
              Text(
                '${current.temperature.toStringAsFixed(0)}°',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 54,
                  height: 1,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
          Text(current.summary, style: const TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Icon(Icons.wb_sunny_outlined, color: Colors.white70),
              Icon(Icons.cloud_outlined, color: Colors.white70),
              Icon(Icons.grain, color: Colors.white70),
              Icon(Icons.cloud_queue, color: Colors.white70),
              Icon(Icons.air, color: Colors.white70),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _MetricChip(label: 'Sensacion', value: '${current.feelsLike.toStringAsFixed(1)}°C'),
              _MetricChip(label: 'Humedad', value: '${current.humidity}%'),
              _MetricChip(label: 'Viento', value: '${current.windSpeed.toStringAsFixed(1)} km/h'),
            ],
          ),
        ],
      ),
    );
  }
}

class ForecastList extends StatelessWidget {
  const ForecastList({super.key, required this.forecast});

  final List<DailyForecast> forecast;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: Colors.white.withValues(alpha: 0.08),
        border: Border.all(color: Colors.white24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pronostico 5 dias',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          ...forecast.take(5).map((item) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      DateFormat('EEE dd/MM', 'es').format(item.date),
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ),
                  Icon(_weatherIconForCode(item.weatherCode), color: Colors.white70, size: 16),
                  const SizedBox(width: 10),
                  Text('Min ${item.minTemp.toStringAsFixed(0)}°', style: const TextStyle(color: Colors.white70)),
                  const SizedBox(width: 10),
                  Text('Max ${item.maxTemp.toStringAsFixed(0)}°', style: const TextStyle(color: Colors.white)),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

IconData _weatherIconForCode(int code) {
  if (code == 0) {
    return Icons.wb_sunny;
  }
  if (code >= 1 && code <= 3) {
    return Icons.cloud;
  }
  if ((code >= 51 && code <= 67) || (code >= 80 && code <= 82)) {
    return Icons.umbrella;
  }
  if ((code >= 71 && code <= 77) || (code >= 85 && code <= 86)) {
    return Icons.ac_unit;
  }
  if (code >= 95) {
    return Icons.thunderstorm;
  }
  return Icons.cloud_outlined;
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white24),
      ),
      child: Text(
        '$label: $value',
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}
