/// A tiny product catalogue app: a list screen and a detail screen.
///
/// The data is local (see `data/sample_products.dart`) so the app runs with
/// no backend, no API key and no internet connection.
library;

import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';

void main() => runApp(const CatalogueApp());

class CatalogueApp extends StatelessWidget {
  const CatalogueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catalogue',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2F6FED)),
        appBarTheme: const AppBarTheme(centerTitle: false),
      ),
      home: const HomeScreen(),
    );
  }
}
