import 'package:flutter/material.dart';
import '../../../../../core/theme/app_dimensions.dart';
import '../../../../../shared/widgets/primary_button.dart';

class SecurityScreen extends StatelessWidget {
  const SecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Security')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        child: Column(
          children: [
            const TextField(decoration: InputDecoration(labelText: 'Current Password'), obscureText: true),
            const SizedBox(height: AppDimensions.spacing16),
            const TextField(decoration: InputDecoration(labelText: 'New Password'), obscureText: true),
            const SizedBox(height: AppDimensions.spacing16),
            const TextField(decoration: InputDecoration(labelText: 'Confirm New Password'), obscureText: true),
            const SizedBox(height: AppDimensions.spacing32),
            PrimaryButton(text: 'Update Password', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
