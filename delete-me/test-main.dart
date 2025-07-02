import 'package:flutter/material.dart';
import 'package:stateprovider/tabs/Explore.dart';
import 'package:stateprovider/tabs/HomeTab.dart';
import 'package:stateprovider/tabs/Profile.dart';

void main() => runApp(const MyLayoutDemoApp());

class MyLayoutDemoApp extends StatelessWidget {
  const MyLayoutDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Layout Demo',
      home: DefaultTabController(
        length: 3, // Required for TabBar and TabBarView
        child: Scaffold(
          appBar: AppBar(
            title: const Text(
              'Flutter Layout Demo',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
            bottom: const TabBar(
              labelColor: Colors.white,
              indicatorColor: Colors.yellow,
              tabs: [
                Tab(icon: Icon(Icons.home), text: 'Home'),
                Tab(icon: Icon(Icons.explore), text: 'Explore'),
                Tab(icon: Icon(Icons.person), text: 'Profile'),
              ],
            ),
          ),

          // Side navigation drawer
          drawer: const Drawer(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ListTile(leading: Icon(Icons.home), title: Text('Home')),
                ListTile(leading: Icon(Icons.info), title: Text('About')),
                ListTile(
                    leading: Icon(Icons.contact_mail), title: Text('Contact')),
              ],
            ),
          ),

          // Main content inside tabs
          body: const TabBarView(
            children: [
              HomeTab(),
              ExploreTab(),
              ProfileTab(),
            ],
          ),

          // Bottom nav (purely visual here)
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: 0,
            selectedItemColor: Colors.blue,
            items: const [
              BottomNavigationBarItem(
                  icon: Icon(Icons.dashboard), label: "Dashboard"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.settings), label: "Settings"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.logout), label: "Logout"),
            ],
          ),
        ),
      ),
    );
  }
}
