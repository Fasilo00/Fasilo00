import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help & Support')),
      body: ListView(
        children: const [
          ExpansionTile(title: Text('How do I access a course?'), children: [Padding(padding: EdgeInsets.all(16), child: Text('Go to the Courses tab and select a course to view its resources.'))]),
          ExpansionTile(title: Text('How do rewards work?'), children: [Padding(padding: EdgeInsets.all(16), child: Text('You earn points by completing learning activities and maintaining a study streak.'))]),
        ],
      ),
    );
  }
}
