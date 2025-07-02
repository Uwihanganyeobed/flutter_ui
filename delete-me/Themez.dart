import 'package:flutter/material.dart';

void main() {
  runApp(const Advanced());
}

class Advanced extends StatefulWidget {
  const Advanced({super.key});

  @override
  State<Advanced> createState() => _AdvancedState();
}

class _AdvancedState extends State<Advanced> {
  bool isLightTheme = true;

  final ThemeData lightTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.purple, brightness: Brightness.light));

  final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.purple, brightness: Brightness.dark),
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: lightTheme,
      themeMode: isLightTheme ? ThemeMode.light : ThemeMode.dark,
      darkTheme: darkTheme,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('The Layout View'),
          actions: [
            IconButton(
                onPressed: () {
                  setState(() {
                    isLightTheme = !isLightTheme;
                  });
                },
                icon: Icon(isLightTheme ? Icons.light_mode : Icons.dark_mode))
          ],
        ),
      ),
    );
  }
}
