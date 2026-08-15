import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/data/mock_data.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  String selectedCategory = 'All';
  final categories = ['All', 'Engineering', 'Science', 'Computer Science', 'Mathematics'];

  @override
  Widget build(BuildContext context) {
    final filteredCourses = selectedCategory == 'All'
        ? MockData.courses
        : MockData.courses.where((c) => c['category'] == selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Courses'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spacing16, vertical: AppDimensions.spacing8),
            child: Row(
              children: categories.map((category) {
                final isSelected = selectedCategory == category;
                return Padding(
                  padding: const EdgeInsets.only(right: AppDimensions.spacing8),
                  child: FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (bool selected) {
                      setState(() => selectedCategory = category);
                    },
                    backgroundColor: Colors.white,
                    selectedColor: AppColors.primary.withOpacity(0.1),
                    checkmarkColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: isSelected ? AppColors.primary : AppColors.textSecondary,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
      body: filteredCourses.isEmpty
          ? const Center(child: Text('No courses found for this category.'))
          : ListView.separated(
              padding: const EdgeInsets.all(AppDimensions.spacing16),
              itemCount: filteredCourses.length,
              separatorBuilder: (_, __) => const SizedBox(height: AppDimensions.spacing12),
              itemBuilder: (context, index) {
                final course = filteredCourses[index];
                return Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(AppDimensions.radius16),
                    onTap: () => context.push('/courses/${course['id']}'),
                    child: Padding(
                      padding: const EdgeInsets.all(AppDimensions.spacing16),
                      child: Row(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(AppDimensions.radius12),
                            ),
                            child: const Icon(Icons.class_, size: 40, color: AppColors.primary),
                          ),
                          const SizedBox(width: AppDimensions.spacing16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(course['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                const SizedBox(height: AppDimensions.spacing4),
                                Text(course['category'], style: const TextStyle(color: AppColors.textHint)),
                                const SizedBox(height: AppDimensions.spacing8),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('${course['resourcesCount']} Resources', style: const TextStyle(fontSize: 12)),
                                    if (course['progress'] > 0)
                                      Text('${(course['progress'] * 100).toInt()}%', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12)),
                                  ],
                                ),
                                if (course['progress'] > 0) ...[
                                  const SizedBox(height: AppDimensions.spacing4),
                                  LinearProgressIndicator(value: course['progress']),
                                ]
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
    );
  }
}
