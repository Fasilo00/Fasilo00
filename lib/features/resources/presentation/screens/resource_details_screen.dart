import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../shared/widgets/primary_button.dart';

class ResourceDetailsScreen extends StatelessWidget {
  final String resourceId;

  const ResourceDetailsScreen({super.key, required this.resourceId});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resource Details'),
        actions: [
          IconButton(icon: const Icon(Icons.bookmark_border), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Resource Icon
            Center(
              child: Container(
                padding: const EdgeInsets.all(AppDimensions.spacing32),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.picture_as_pdf, size: 64, color: AppColors.secondary),
              ),
            ),
            const SizedBox(height: AppDimensions.spacing32),

            Center(child: Text('Lecture Note', style: TextStyle(color: AppColors.secondary, fontWeight: FontWeight.bold, letterSpacing: 1.2))),
            const SizedBox(height: AppDimensions.spacing8),
            Center(child: Text('Boolean Algebra Basics', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
            const SizedBox(height: AppDimensions.spacing8),
            const Center(child: Text('Digital Logic Design • Chapter 1', style: TextStyle(color: AppColors.textSecondary))),
            const SizedBox(height: AppDimensions.spacing32),

            const Text('Description', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: AppDimensions.spacing8),
            const Text('This lecture note covers the fundamental concepts of Boolean Algebra, logic gates, truth tables, and basic simplification techniques.', style: TextStyle(color: AppColors.textSecondary, height: 1.5)),
            const SizedBox(height: AppDimensions.spacing40),

            PrimaryButton(text: 'Open Document', onPressed: () {}),
            const SizedBox(height: AppDimensions.spacing16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.download),
                label: const Text('Download Offline'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: AppDimensions.spacing16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radius12)),
                ),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
