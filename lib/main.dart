// lib/main.dart
import 'package:flutter/material.dart';
import 'pages/welcome_page.dart';
import 'pages/countries_page.dart';
import 'pages/country_detail_page.dart';
import 'pages/about_page.dart';
import 'models/country.dart';

void main() {
  runApp(const AtlasApp());
}

class AtlasApp extends StatelessWidget {
  const AtlasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Atlas Géographique',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue.shade700,
          brightness: Brightness.light,
        ),
        appBarTheme: AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.blue.shade700,
          foregroundColor: Colors.white,
        ),
        cardTheme: const CardThemeData(elevation: 3),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 4,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomePage(),
        '/countries': (context) => const CountriesPage(),
        '/about': (context) => const AboutPage(),
        // details route will use pushNamed with arguments
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final Country country = settings.arguments as Country;
          return MaterialPageRoute(
            builder: (context) {
              return CountryDetailPage(country: country);
            },
          );
        }
        return null;
      },
    );
  }
}
