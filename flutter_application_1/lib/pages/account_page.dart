import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 90, 16, 24),
        children: [
          Row(
            children: const [
              CircleAvatar(
                  radius: 32,
                  backgroundImage: AssetImage("assets/profile_zaro.png")),
              SizedBox(width: 12),
              Expanded(
                child: Text("Parent Name",
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _accountTile(Icons.child_care, "Child", "Zaro (5‑8, M)"),
          const SizedBox(height: 8),
          _accountTile(Icons.email, "Email", "parent@example.com"),
          const SizedBox(height: 8),
          _accountTile(
              Icons.lock, "Change Password", "Last updated 2 months ago"),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.logout),
            label: const Text("Log out"),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _accountTile(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      tileColor: const Color(0xFFF7F7F7),
    );
  }
}
