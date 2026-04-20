import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'view_models/siswa_view_model.dart';
import 'theme/app_theme.dart';
import 'views/home_screen.dart';
import 'views/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SiswaViewModel(),
      child: MaterialApp(
        title: 'Student Management',
        theme: AppTheme.theme,
        debugShowCheckedModeBanner: false,
        home: const SplashScreen(),
      ),
    );
  }
}