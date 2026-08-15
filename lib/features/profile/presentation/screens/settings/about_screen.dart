import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About StudyRise')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.school, size: 80, color: AppColors.primary),
            SizedBox(height: 16),
            Text('StudyRise', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text('Version 1.0.0', style: TextStyle(color: AppColors.textSecondary)),
            SizedBox(height: 32),
            Text('Learn. Grow. Rise.', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
