import 'package:flutter/material.dart';
import 'package:stateprovider/api-integration/home.dart';
import 'package:stateprovider/tabs/HomeTab.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Hello",
      home: HomeTab(),
    );
  }
}
