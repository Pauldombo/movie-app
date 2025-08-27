import 'package:flutter/material.dart';
import 'package:movieapp/Screen/home.dart';

void main() {
  runApp(const MovieApp());
}

class MovieApp extends StatelessWidget {
  const MovieApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Movie App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
            brightness: Brightness.dark,
            primaryColor: const Color.fromARGB(255, 205, 197, 197),
            scaffoldBackgroundColor: Colors.grey[900],
            textTheme: const TextTheme(
              bodyLarge: TextStyle(color: Color.fromARGB(255, 225, 220, 220)),
              bodyMedium: TextStyle(color: Colors.white),
              bodySmall: TextStyle(color: Colors.white),
            ),
            appBarTheme: AppBarTheme(
                actionsIconTheme: IconThemeData(
                    color: const Color.fromARGB(255, 215, 210, 210)))),
        home: Home());
  }
}
