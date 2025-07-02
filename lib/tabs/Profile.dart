import 'package:flutter/material.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue.shade50,
      padding: const EdgeInsets.all(16),
      child: const Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundImage: NetworkImage("https://i.imgur.com/Mgc11J9.png"),
          ),
          SizedBox(height: 20),
          Text(
            "John Doe",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text("Flutter Developer"),
        ],
      ),
    );
  }
}
