import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../shared/data/mock_data.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../resources/presentation/screens/resource_details_screen.dart';

class CourseDetailsScreen extends StatelessWidget {
  final Map<String, dynamic>? course;
  final String? courseId;

  const CourseDetailsScreen({
    super.key,
    this.course,
    this.courseId,
  });

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> actualCourse = course ?? {};
    if (course == null && courseId != null) {
      actualCourse = MockData.courses.firstWhere(
        (c) => c['id'] == courseId,
        orElse: () => {},
      );
    }

    if (actualCourse.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Course Details')),
        body: const Center(child: Text('Course not found')),
      );
    }

    final resources = actualCourse['resources'] as List<dynamic>? ?? [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Course Details'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(AppDimensions.paddingL),
              color: AppColors.primary,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingS,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                    ),
                    child: Text(
                      actualCourse['category'] ?? 'Category',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.paddingM),
                  Text(
                    actualCourse['title'] ?? 'Title',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.paddingS),
                  Text(
                    actualCourse['description'] ?? 'No description available.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.paddingL),
                  Row(
                    children: [
                      _buildStat(context, Icons.file_present, '${resources.length} Resources'),
                      const SizedBox(width: AppDimensions.paddingL),
                      _buildStat(context, Icons.people, '1,200 Students'),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Learning Materials',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.paddingM),

                  if (resources.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(AppDimensions.paddingXL),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.inbox_outlined,
                              size: 48,
                              color: AppColors.border,
                            ),
                            const SizedBox(height: AppDimensions.paddingS),
                            const Text(
                              'No resources available yet',
                              style: TextStyle(color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: resources.length,
                      itemBuilder: (context, index) {
                        final resource = resources[index];
                        final isVideo = resource['type'] == 'video';

                        return Card(
                          margin: const EdgeInsets.only(bottom: AppDimensions.paddingS),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                          ),
                          child: ListTile(
                            leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: isVideo ? AppColors.warning.withOpacity(0.1) : AppColors.info.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                isVideo ? Icons.play_circle_fill : Icons.picture_as_pdf,
                                color: isVideo ? AppColors.warning : AppColors.info,
                              ),
                            ),
                            title: Text(
                              resource['title'] ?? 'Title',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              resource['author'] ?? 'Unknown Author',
                              style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ResourceDetailsScreen(
                                    resource: resource,
                                    courseId: actualCourse['id'] ?? 'unknown',
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingM),
          child: PrimaryButton(
            text: 'Enroll Now',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Successfully enrolled!')),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildStat(BuildContext context, IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 20),
        const SizedBox(width: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
