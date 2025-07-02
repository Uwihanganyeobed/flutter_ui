import 'package:flutter/material.dart';

class EmployeeeCard extends StatelessWidget {
  final String empId;
  final String empName;
  final int empAge;
  final Color empFavColor;

  const EmployeeeCard(
      {super.key,
      required this.empId,
      required this.empName,
      required this.empAge,
      this.empFavColor = Colors.blue});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: empFavColor,
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.all(25),
      child: Column(
        children: [
          Text('Employee Id: $empId'),
          const SizedBox(height: 20),
          Text('Employee Name: $empName'),
          const SizedBox(height: 20),
          Text('Employee Age: $empAge'),
        ],
      ),
    );
  }
}
