import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../shared/data/mock_data.dart';
import '../../../../shared/widgets/primary_button.dart';

class ResourceDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> resource;
  final String courseId;

  const ResourceDetailsScreen({
    super.key,
    required this.resource,
    required this.courseId,
  });

  @override
  Widget build(BuildContext context) {
    final bool isVideo = resource['type'] == 'video';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resource Details'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Viewer Placeholder (Video Player or PDF Viewer)
            Container(
              height: 250,
              width: double.infinity,
              color: Colors.black87,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isVideo ? Icons.play_circle_outline : Icons.picture_as_pdf,
                      size: 64,
                      color: Colors.white,
                    ),
                    const SizedBox(height: AppDimensions.paddingS),
                    Text(
                      isVideo ? 'Video Player Placeholder' : 'PDF Viewer Placeholder',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingS,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                        ),
                        child: Text(
                          resource['type'].toString().toUpperCase(),
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'Added: ${resource['createdAt'] ?? 'Unknown date'}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.paddingM),

                  Text(
                    resource['title'] ?? 'Untitled Resource',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.paddingS),

                  if (resource['description'] != null)
                    Text(
                      resource['description'],
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),

                  const SizedBox(height: AppDimensions.paddingL),
                  const Divider(),
                  const SizedBox(height: AppDimensions.paddingM),

                  Text(
                    'About this resource',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.paddingM),

                  _buildInfoRow(context, Icons.folder_outlined, 'Course', MockData.courses.firstWhere((c) => c['id'] == courseId, orElse: () => {'title': 'Unknown Course'})['title']),
                  if (resource['author'] != null)
                    _buildInfoRow(context, Icons.person_outline, 'Author', resource['author']),
                  if (resource['size'] != null)
                    _buildInfoRow(context, Icons.data_usage, 'Size', resource['size']),
                  if (resource['duration'] != null)
                    _buildInfoRow(context, Icons.access_time, 'Duration', resource['duration']),

                  const SizedBox(height: AppDimensions.paddingXL),

                  PrimaryButton(
                    text: isVideo ? 'Mark as Watched' : 'Download Resource',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(isVideo ? 'Video marked as watched' : 'Download started...'),
                          backgroundColor: AppColors.success,
                        ),
                      );
                    },
                    icon: isVideo ? Icons.check_circle_outline : Icons.download_rounded,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.paddingM),
      child: Row(
        children: [
          Icon(icon, size: 24, color: AppColors.textSecondary),
          const SizedBox(width: AppDimensions.paddingM),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
