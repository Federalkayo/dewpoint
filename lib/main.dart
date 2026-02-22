import 'package:dewpoint/screens/intro_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const DewpointApp());
}

class DewpointApp extends StatelessWidget {
  const DewpointApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const IntroScreen(),
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blueGrey,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
        )      
    );
  }
}
