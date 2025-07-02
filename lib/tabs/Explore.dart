import 'package:flutter/material.dart';

class ExploreTab extends StatelessWidget {
  const ExploreTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text(
            "Action Buttons",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // Row of Buttons with gaps
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.send),
                  label: const Text("Send"),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextButton(
                  onPressed: () {},
                  child: const Text("Message"),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  child: const Icon(Icons.info),
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          // Row of images
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Image.network('https://i.imgur.com/Mgc11J9.png',
                  width: 80, height: 80),
              Image.network('https://i.imgur.com/Mgc11J9.png',
                  width: 80, height: 80),
              Image.network('https://i.imgur.com/Mgc11J9.png',
                  width: 80, height: 80),
            ],
          ),
        ],
      ),
    );
  }
}
