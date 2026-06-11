import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/app_controller.dart';
import 'app_routes.dart';
import 'app_theme.dart';

class FlipMindApp extends StatelessWidget {
  const FlipMindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppController>(
      builder: (_, appController, __) {
        return MaterialApp(
          title: 'FlipMind',
          debugShowCheckedModeBanner: false,
          themeMode: appController.themeMode,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          initialRoute: AppRoutes.splash,
          onGenerateRoute: AppRoutes.generateRoute,
        );
      },
    );
  }
}
