import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'routes.dart';
import 'services/mock_service.dart';

void main() {
  runApp(const BoraTrocarApp());
}

class BoraTrocarApp extends StatelessWidget {
  const BoraTrocarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AppState>(
          create: (_) => AppState(MockAdService(), MockLocationService()),
        ),
      ],
      child: MaterialApp(
        title: 'Bora Trocar!',
        theme: ThemeData(
          primaryColor: const Color(0xFF4CAF50),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF4CAF50),
            brightness: Brightness.light,
          ),
          useMaterial3: true,
        ),
        initialRoute: AppRoutes.onboarding,
        routes: AppRoutes.buildRoutes(),
      ),
    );
  }
}
