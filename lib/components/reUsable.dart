import 'package:flutter/material.dart';

// This is your custom reusable widget (like a React component with props)
class StudentCard extends StatelessWidget {
  final String name;
  final int age;
  final Color color;

  const StudentCard({
    super.key,
    required this.name,
    required this.age,
    this.color = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      margin: const EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Text('Name: $name', style: const TextStyle(fontSize: 18)),
            Text('Age: $age', style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}