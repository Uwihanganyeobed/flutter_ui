import 'package:flutter/material.dart';
import 'package:stateprovider/components/employeeData.dart';
// import 'package:stateprovider/components/reUsable.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  MyApp({super.key});

  List employee1 = ["000x1", "Vargas", 22];
  List employee2 = ["000x7", "Mayor", 23, Colors.yellow];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Reusable Demo",
      home: Scaffold(
        appBar: AppBar(
          centerTitle: false,
          title: const Text('Props Example'),
        ),
        body: Center(
          child: ListView(
            children: [
              EmployeeeCard(
                  empId: employee1[0],
                  empName: employee1[1],
                  empAge: employee1[2]),
              EmployeeeCard(
                empId: employee2[0],
                empName: employee2[1],
                empAge: employee2[2],
                empFavColor: employee2[3],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(title: const Text("Props Example")),
//         body: ListView(
//           padding: const EdgeInsets.all(20),
//           children: const [
//             StudentCard(name: "Obed", age: 21),
//             StudentCard(name: "Uwase", age: 23, color: Colors.purple),
//             StudentCard(name: "Mugisha", age: 19, color: Colors.green),
//           ],
//         ),
//       ),
//     );
//   }
// }
