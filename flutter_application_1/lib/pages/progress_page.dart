import 'package:flutter/material.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 90, 16, 16),
        children: [
          Card(
            elevation: 2,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: const Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Weekly Progress",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text("Blocks ↓ 12% • Repetitions ↓ 9% • Fluency ↑ 15%"),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.star),
            title: const Text("Streak"),
            subtitle: const Text("You’re on a 5‑day streak. Keep going!"),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            tileColor: const Color(0xFFF7F7F7),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.mic),
            title: const Text("Attempts this week"),
            subtitle: const Text("23 speech attempts across 4 stories"),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            tileColor: const Color(0xFFF7F7F7),
          ),
        ],
      ),
    );
  }
}
