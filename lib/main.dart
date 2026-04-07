import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'data/local/local_storage_service.dart';
import 'data/repositories/weather_repository.dart';
import 'data/services/weather_api_service.dart';
import 'presentation/providers/weather_provider.dart';
import 'presentation/screens/dashboard_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es');
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WeatherProvider(
        repository: WeatherRepository(WeatherApiService()),
        storage: LocalStorageService(),
      )..initialize(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Clima Movil',
        theme: AppTheme.lightTheme,
        home: const DashboardScreen(),
      ),
    );
  }
}
