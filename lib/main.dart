import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_provider.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(
    // 1. Initialize Provider at the very top of the widget tree
    ChangeNotifierProvider(
      create: (context) => AppProvider(),
      child: const GradeTrackerApp(),
    ),
  );
}

class GradeTrackerApp extends StatelessWidget {
  const GradeTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. Listen to the provider to know which theme is active
    final isDark = context.watch<AppProvider>().isDarkMode;

    return MaterialApp(
      title: 'Grade Tracker',
      debugShowCheckedModeBanner: false,

      // Toggle between light and dark mode automatically
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,

      // --- CUSTOM LIGHT THEME ---
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(
          0xFFF5F5F5,
        ), // Light gray background
        primaryColor: const Color(0xFF1E88E5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E88E5), // Blue app bar
          foregroundColor: Colors.white, // White text/icons on app bar
          elevation: 2,
        ),
        cardTheme: const CardThemeData(color: Colors.white, elevation: 1),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: Color(0xFF1E88E5),
          unselectedItemColor: Colors.grey,
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.black87),
          bodyMedium: TextStyle(color: Colors.black87),
          titleLarge: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(),
        ),
      ),

      // --- CUSTOM DARK THEME ---
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(
          0xFF121212,
        ), // Deep dark background
        primaryColor: const Color(0xFFBB86FC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1F1B24), // Darker app bar
          foregroundColor: Colors.white,
          elevation: 2,
        ),
        cardTheme: const CardThemeData(
          color: Color(0xFF1F1B24), // Slightly lighter than scaffold
          elevation: 1,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF1F1B24),
          selectedItemColor: Color(0xFFBB86FC), // Purple accent for dark mode
          unselectedItemColor: Colors.white54,
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white70),
          bodyMedium: TextStyle(color: Colors.white70),
          titleLarge: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFF1F1B24),
          border: OutlineInputBorder(),
        ),
      ),

      // 3. Point home to the MainScreen scaffold we will build next
      home: MainScreen(),
    );
  }
}
