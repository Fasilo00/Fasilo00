import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../shared/widgets/empty_state.dart';

class ResourceListScreen extends StatelessWidget {
  final String category;

  const ResourceListScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    // Mock empty state for demonstration if category is Empty
    final bool isEmpty = category == 'Assignments';

    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: isEmpty
          ? EmptyState(
              icon: Icons.assignment_late,
              title: 'No $category Available',
              message: 'Check back later for new materials.',
            )
          : ListView.separated(
              padding: const EdgeInsets.all(AppDimensions.spacing16),
              itemCount: 4,
              separatorBuilder: (_, __) => const SizedBox(height: AppDimensions.spacing12),
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.secondary.withOpacity(0.1),
                      child: const Icon(Icons.picture_as_pdf, color: AppColors.secondary),
                    ),
                    title: Text('Chapter ${index + 1} $category', style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text('Updated 2 days ago'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                );
              },
            ),
    );
  }
}
