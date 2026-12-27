import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String language = 'Myanmar';
  bool notifications = true;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Profile & Settings')),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      const CircleAvatar(radius: 38, child: Icon(Icons.person, size: 40)),
      const SizedBox(height: 12),
      const Center(child: Text('Movie Lover', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
      const Center(child: Text('Guest account', style: TextStyle(color: Colors.white54))),
      const SizedBox(height: 28),
      const Text('PREFERENCES', style: TextStyle(color: Colors.white54, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      ListTile(leading: const Icon(Icons.language), title: const Text('App Language'),
        trailing: DropdownButton<String>(value: language, items: const [
          DropdownMenuItem(value: 'Myanmar', child: Text('Myanmar')),
          DropdownMenuItem(value: 'English', child: Text('English')),
        ], onChanged: (v) => setState(() => language = v ?? language))),
      SwitchListTile(value: notifications, onChanged: (v) => setState(() => notifications = v),
        secondary: const Icon(Icons.notifications_outlined), title: const Text('Notifications')),
      const Divider(),
      const ListTile(leading: Icon(Icons.privacy_tip_outlined), title: Text('Privacy Policy')),
      const ListTile(leading: Icon(Icons.info_outline), title: Text('About CINE RECAP'), subtitle: Text('Version 0.1.0')),
    ]),
  );
}
