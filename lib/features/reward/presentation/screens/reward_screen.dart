import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../shared/data/mock_data.dart';

class RewardScreen extends StatelessWidget {
  const RewardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rewards & Progress'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildPointsCard(context),
            const SizedBox(height: AppDimensions.paddingL),

            Text(
              'Achievements',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.paddingM),
            _buildAchievementsList(),

            const SizedBox(height: AppDimensions.paddingL),
            Text(
              'Recent Progress',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.paddingM),
            _buildProgressList(),
          ],
        ),
      ),
    );
  }

  Widget _buildPointsCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Icon(
            Icons.stars_rounded,
            size: 64,
            color: Colors.white,
          ),
          const SizedBox(height: AppDimensions.paddingS),
          Text(
            '1,250',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Total Study Points',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsList() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppDimensions.paddingM,
        mainAxisSpacing: AppDimensions.paddingM,
        childAspectRatio: 0.85,
      ),
      itemCount: MockData.rewards.length,
      itemBuilder: (context, index) {
        final reward = MockData.rewards[index];
        final bool isEarned = index < 2; // Mock logic for earned status

        return GestureDetector(
          onTap: () {
            _showAchievementDetails(context, reward, isEarned);
          },
          child: Container(
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            decoration: BoxDecoration(
              color: isEarned ? AppColors.surface : Colors.grey[200],
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              border: isEarned ? Border.all(color: AppColors.primaryLight, width: 2) : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _getIconForReward(reward['badge']),
                  size: 48,
                  color: isEarned ? AppColors.primary : Colors.grey,
                ),
                const SizedBox(height: AppDimensions.paddingS),
                Text(
                  reward['title'],
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isEarned ? AppColors.textPrimary : Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${reward['pointsRequired']} pts',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: isEarned ? AppColors.primary : Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showAchievementDetails(BuildContext context, Map<String, dynamic> reward, bool isEarned) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppDimensions.radiusL)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(AppDimensions.paddingL),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                _getIconForReward(reward['badge']),
                size: 80,
                color: isEarned ? AppColors.primary : Colors.grey,
              ),
              const SizedBox(height: AppDimensions.paddingM),
              Text(
                reward['title'],
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppDimensions.paddingS),
              Text(
                isEarned ? 'Achievement Unlocked!' : 'Locked Achievement',
                style: TextStyle(
                  color: isEarned ? AppColors.success : Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppDimensions.paddingM),
              Text(
                reward['description'],
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: AppDimensions.paddingL),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingM),
                    backgroundColor: AppColors.primary,
                  ),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProgressList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: MockData.userProgress.length,
      itemBuilder: (context, index) {
        final progress = MockData.userProgress[index];
        final course = MockData.courses.firstWhere((c) => c['id'] == progress['courseId']);
        final progressValue = progress['progress'] as double;

        return Card(
          margin: const EdgeInsets.only(bottom: AppDimensions.paddingM),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      course['title'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '${(progressValue * 100).toInt()}%',
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.paddingS),
                LinearProgressIndicator(
                  value: progressValue,
                  backgroundColor: AppColors.primaryLight,
                  color: AppColors.primary,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  IconData _getIconForReward(String badge) {
    switch (badge) {
      case 'starter_badge': return Icons.rocket_launch;
      case 'learner_badge': return Icons.menu_book;
      case 'scholar_badge': return Icons.school;
      case 'master_badge': return Icons.emoji_events;
      default: return Icons.star;
    }
  }
}
