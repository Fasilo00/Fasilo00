import 'package:flutter/material.dart';
import '../../../../../core/theme/app_dimensions.dart';

class PersonalInfoScreen extends StatelessWidget {
  const PersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Personal Information')),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        children: const [
          ListTile(title: Text('Name'), subtitle: Text('Fasil Fikadu')),
          ListTile(title: Text('Email'), subtitle: Text('fasil@example.com')),
          ListTile(title: Text('Phone'), subtitle: Text('+251 911 123 456')),
          ListTile(title: Text('Gender'), subtitle: Text('Male')),
        ],
      ),
    );
  }
}
