import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../../shared/data/mock_data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const CircleAvatar(radius: 16, child: Icon(Icons.person, size: 20)),
            const SizedBox(width: AppDimensions.spacing12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Good Morning, Student', style: theme.textTheme.bodyMedium),
                Text('Ready to learn?', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Badge(
              label: Text('3'),
              child: Icon(Icons.notifications_outlined),
            ),
            onPressed: () {},
          ),
          const SizedBox(width: AppDimensions.spacing8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            GestureDetector(
              onTap: () => context.go('/search'),
              child: Container(
                padding: const EdgeInsets.all(AppDimensions.spacing16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: AppColors.textHint),
                    SizedBox(width: AppDimensions.spacing12),
                    Text('Search courses, books, notes...', style: TextStyle(color: AppColors.textHint)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.spacing24),

            // Continue Learning
            const SectionHeader(title: 'Continue Learning'),
            const SizedBox(height: AppDimensions.spacing12),
            Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(AppDimensions.radius16),
                onTap: () {},
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.spacing16),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(AppDimensions.radius8),
                        ),
                        child: const Icon(Icons.memory, color: AppColors.primary, size: 32),
                      ),
                      const SizedBox(width: AppDimensions.spacing16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Digital Logic Design', style: TextStyle(fontWeight: FontWeight.bold)),
                            const SizedBox(height: AppDimensions.spacing4),
                            Text('Boolean Algebra', style: theme.textTheme.bodySmall),
                            const SizedBox(height: AppDimensions.spacing8),
                            Row(
                              children: [
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                                    child: const LinearProgressIndicator(value: 0.72, minHeight: 6),
                                  ),
                                ),
                                const SizedBox(width: AppDimensions.spacing8),
                                Text('72%', style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.spacing24),

            // Recommended Courses
            SectionHeader(
              title: 'Recommended Courses',
              actionText: 'See all',
              onActionTap: () => context.go('/courses'),
            ),
            const SizedBox(height: AppDimensions.spacing12),
            SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: MockData.courses.length,
                itemBuilder: (context, index) {
                  final course = MockData.courses[index];
                  return Container(
                    width: 160,
                    margin: const EdgeInsets.only(right: AppDimensions.spacing16),
                    child: Card(
                      child: InkWell(
                        onTap: () {},
                        borderRadius: BorderRadius.circular(AppDimensions.radius16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 80,
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.1),
                                borderRadius: const BorderRadius.vertical(top: Radius.circular(AppDimensions.radius16)),
                              ),
                              child: const Center(child: Icon(Icons.book, size: 40, color: AppColors.primary)),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(AppDimensions.spacing12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(course['title'], style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
                                  const SizedBox(height: AppDimensions.spacing4),
                                  Text('${course['resourcesCount']} Resources', style: theme.textTheme.bodySmall),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppDimensions.spacing24),

            // Recent Resources
            const SectionHeader(title: 'Recent Resources'),
            const SizedBox(height: AppDimensions.spacing12),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: MockData.recentResources.length,
              separatorBuilder: (context, index) => const SizedBox(height: AppDimensions.spacing8),
              itemBuilder: (context, index) {
                final resource = MockData.recentResources[index];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.secondary.withOpacity(0.1),
                      child: Icon(
                        resource['icon'] == 'video' ? Icons.play_circle : Icons.description,
                        color: AppColors.secondary,
                      ),
                    ),
                    title: Text(resource['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${resource['course']} • ${resource['time']}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
