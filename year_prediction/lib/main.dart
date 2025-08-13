// main.dart
import 'package:flutter/material.dart';
import 'package:year_prediction/homepage.dart';
import 'theme.dart';

import 'loading_page.dart';
import 'result_page.dart';

void main() {
  runApp(const YearPredictorApp());
}

class YearPredictorApp extends StatelessWidget {
  const YearPredictorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Year Predictor',
      debugShowCheckedModeBanner: false,
      theme: galaxyTheme,
      routes: {
        '/': (context) => const HomePage(),
        '/loading': (context) => const LoadingPage(),
        '/result': (context) => const ResultPage(),
      },
      initialRoute: '/',
    );
  }
}
