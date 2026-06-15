import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'movie_module/logics/movie_theme_logic.dart';
import 'movie_module/logics/movie_gridstyle_logic.dart';
import 'movie_module/screens/parent_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MovieGridstyleLogic()),
        ChangeNotifierProvider(create: (_) => MovieThemeLogic()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // CRITICAL: This line forces MaterialApp to rebuild when toggleDark() is clicked
    final themeLogic = context.watch<MovieThemeLogic>();

    return MaterialApp(
      title: 'The Movie App',
      debugShowCheckedModeBanner: false,
      
      // Explicitly define both themes
      theme: ThemeData(
        useMaterial3: true, 
        brightness: Brightness.light
      ),
      darkTheme: ThemeData(
        useMaterial3: true, 
        brightness: Brightness.dark
      ),
      
      // CRITICAL: Maps the state changes to Flutter's theme engine
      themeMode: themeLogic.dark ? ThemeMode.dark : ThemeMode.light, 
      
      home: const ParentScreen(),
    );
  }
}
