import 'package:flutter/material.dart';
import 'package:daily_quote/Daily_quote.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DailyQuote(),
    );
  }
}
