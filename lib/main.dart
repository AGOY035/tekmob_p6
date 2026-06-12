import 'package:flutter/material.dart';
import 'pages/report_page.dart';

void main() {
  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const maroon =
        Color(0xFF800000);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pelaporan Lapangan',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: maroon,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: maroon,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme:
            ElevatedButtonThemeData(
          style:
              ElevatedButton.styleFrom(
            backgroundColor: maroon,
            foregroundColor:
                Colors.white,
          ),
        ),
      ),
      home: const ReportPage(),
    );
  }
}