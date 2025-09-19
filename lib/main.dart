import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/details_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter v.3',
      theme: ThemeData(useMaterial3: true),
      // "Router": en routes-tabell för Navigator
      routes: {
        '/': (context) => const HomePage(),
      },
      initialRoute: '/',
    );
  }
}
