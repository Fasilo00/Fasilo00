import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../../shared/data/mock_data.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppDimensions.spacing24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppDimensions.radius16),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      const CircleAvatar(radius: 40, backgroundColor: AppColors.primaryLight, child: Icon(Icons.person, size: 40, color: Colors.white)),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                        child: const Icon(Icons.camera_alt, size: 16, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.spacing16),
                  Text('Fasil Fikadu', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: AppDimensions.spacing4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                    child: const Text('Student', style: TextStyle(color: AppColors.secondary, fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                  const SizedBox(height: AppDimensions.spacing16),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.school, size: 16, color: AppColors.textSecondary),
                      SizedBox(width: 8),
                      Text('Jimma University', style: TextStyle(color: AppColors.textSecondary)),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.spacing8),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.computer, size: 16, color: AppColors.textSecondary),
                      SizedBox(width: 8),
                      Text('Electrical & Computer Eng.', style: TextStyle(color: AppColors.textSecondary)),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.spacing24),
                  OutlinedButton(
                    onPressed: () => context.push('/profile/edit'),
                    child: const Text('Edit Profile'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.spacing32),

            // Statistics
            const SectionHeader(title: 'Statistics'),
            const SizedBox(height: AppDimensions.spacing12),
            Row(
              children: [
                Expanded(child: _buildStatCard(context, '12', 'Courses\nEnrolled', Icons.book)),
                const SizedBox(width: AppDimensions.spacing16),
                Expanded(child: _buildStatCard(context, '78%', 'Overall\nProgress', Icons.trending_up)),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing16),
            Row(
              children: [
                Expanded(child: _buildStatCard(context, '14', 'Achievements\nUnlocked', Icons.emoji_events)),
                const SizedBox(width: AppDimensions.spacing16),
                Expanded(child: _buildStatCard(context, '48', 'Hours\nLearned', Icons.schedule)),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing32),

            // Account Settings
            const SectionHeader(title: 'Account'),
            const SizedBox(height: AppDimensions.spacing12),
            Card(
              child: Column(
                children: [
                  _buildListTile(context, Icons.person_outline, 'Personal Information', '/profile/personal-info'),
                  const Divider(height: 1),
                  _buildListTile(context, Icons.security, 'Security', '/profile/security'),
                  const Divider(height: 1),
                  _buildListTile(context, Icons.notifications_none, 'Notifications', '/profile/notifications'),
                  const Divider(height: 1),
                  _buildListTile(context, Icons.help_outline, 'Help & Support', '/profile/help'),
                  const Divider(height: 1),
                  _buildListTile(context, Icons.info_outline, 'About StudyRise', '/profile/about'),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.logout, color: AppColors.error),
                    title: const Text('Sign Out', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.bold)),
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String value, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacing16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(height: AppDimensions.spacing12),
          Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        ],
      ),
    );
  }

  Widget _buildListTile(BuildContext context, IconData icon, String title, String route) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textSecondary),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: () => context.push(route),
    );
  }
}
