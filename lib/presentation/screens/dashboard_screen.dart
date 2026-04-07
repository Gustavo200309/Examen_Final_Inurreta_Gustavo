import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/weather_provider.dart';
import 'favorites_screen.dart';
import 'history_screen.dart';
import 'home_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherProvider>(
      builder: (context, provider, _) {
        final screens = <Widget>[
          const HomeScreen(),
          const FavoritesScreen(),
          const HistoryScreen(),
        ];

        final titles = <String>['Clima', 'Favoritos', 'Historial'];

        return Scaffold(
          appBar: AppBar(title: Text(titles[provider.currentTab])),
          body: screens[provider.currentTab],
          bottomNavigationBar: NavigationBar(
            selectedIndex: provider.currentTab,
            onDestinationSelected: provider.setCurrentTab,
            destinations: const [
              NavigationDestination(icon: Icon(Icons.cloud_outlined), label: 'Inicio'),
              NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Favoritos'),
              NavigationDestination(icon: Icon(Icons.history), label: 'Historial'),
            ],
          ),
        );
      },
    );
  }
}
