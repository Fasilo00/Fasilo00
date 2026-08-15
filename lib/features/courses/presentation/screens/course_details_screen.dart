import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../shared/widgets/primary_button.dart';

class CourseDetailsScreen extends StatelessWidget {
  final String courseId;

  const CourseDetailsScreen({super.key, required this.courseId});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Course Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Course Header
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppDimensions.radius16),
              ),
              child: const Icon(Icons.menu_book, size: 80, color: AppColors.primary),
            ),
            const SizedBox(height: AppDimensions.spacing24),

            Text('Digital Logic Design', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: AppDimensions.spacing8),
            const Text('Learn the fundamentals of digital logic, Boolean algebra, logic gates, and digital systems.', style: TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: AppDimensions.spacing24),

            // Progress Section
            Text('Progress', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: AppDimensions.spacing8),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: const LinearProgressIndicator(value: 0.72, minHeight: 8),
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing12),
                const Text('72%', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing24),

            PrimaryButton(text: 'Continue Learning', onPressed: () {}),
            const SizedBox(height: AppDimensions.spacing32),

            // Resources Categories
            Text('Resources', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: AppDimensions.spacing12),
            _buildResourceCategory(context, Icons.menu_book, 'Textbooks', 4),
            _buildResourceCategory(context, Icons.edit_document, 'Lecture Notes', 8),
            _buildResourceCategory(context, Icons.assignment, 'Assignments', 5),
            _buildResourceCategory(context, Icons.play_circle, 'Videos', 12),
          ],
        ),
      ),
    );
  }

  Widget _buildResourceCategory(BuildContext context, IconData icon, String title, int count) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacing12),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(count.toString(), style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textHint)),
            const SizedBox(width: AppDimensions.spacing8),
            const Icon(Icons.chevron_right),
          ],
        ),
        onTap: () => context.push('/resources/1'),
      ),
    );
  }
}
