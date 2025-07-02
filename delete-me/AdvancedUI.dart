// // Filename: main.dart

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// void main() {
//   runApp(
//     // Wrapping the whole app in a ChangeNotifierProvider (Provider-style)
//     ChangeNotifierProvider(
//       create: (_) => CounterProvider(),
//       child: const MyApp(),
//     ),
//   );
// }

// // === 1. Provider State (Simple State with ChangeNotifier) ===
// class CounterProvider with ChangeNotifier {
//   int _count = 0;
//   int get count => _count;

//   void increment() {
//     _count++;
//     notifyListeners();
//   }

//   void decrement() {
//     _count--;
//     notifyListeners();
//   }
// }

// // === 2. App Root Widget ===
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'State Management Demo',
//       theme: ThemeData(useMaterial3: true),
//       home: const HomePage(),
//     );
//   }
// }

// // === 3. Home UI Using Provider State ===
// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//  @override
//   Widget build(BuildContext context) {
//     // Reading the state
//     final counter = Provider.of<CounterProvider>(context);

//     return Scaffold(
//       appBar: AppBar(title: const Text('Provider State Demo')),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Text('Current Count:', style: TextStyle(fontSize: 22)),
//             Text('${counter.count}',
//                 style:
//                     const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 ElevatedButton(
//                     onPressed: counter.increment,
//                     child: const Text('Increment')),
//                 const SizedBox(width: 10),
//                 ElevatedButton(
//                     onPressed: counter.decrement,
//                     child: const Text('Decrement')),
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

// /*
// === Advanced State Management Options ===

// 1. Provider ✅ (this example)
//    - Lightweight, simple, and Flutter-official.
//    - Good for small to medium apps.

// 2. Riverpod ✅
//    - Safer & more scalable than Provider.
//    - Works without BuildContext.
//    - Allows global and local providers.

// 3. GetX ✅
//    - Simple syntax, reactive programming.
//    - Combines state mgmt, navigation, and DI.

// 4. Bloc / Cubit ✅
//    - Predictable, event/state-based architecture.
//    - Used in large production apps (more boilerplate).

// 5. MobX ✅
//    - Reactive: use `Observable`, `Action`, `Computed`.
//    - Automatically tracks dependencies.
// */
