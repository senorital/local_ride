import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/ride_home/presentation/pages/ride_home.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const RideHomePage(),
    );
  }
}
