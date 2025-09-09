import 'package:flutter/material.dart';

// ignore: use_key_in_widget_constructors
class AboutTeamScreen extends StatelessWidget {
  final List<String> team = ["محمد", "أحمد", "سارة", "ليلى"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("فريق التطوير")),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: team.length,
        itemBuilder: (_, i) =>
            ListTile(leading: const Icon(Icons.person), title: Text(team[i])),
      ),
    );
  }
}
