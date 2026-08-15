import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/courses/presentation/screens/courses_screen.dart';
import '../../features/courses/presentation/screens/course_details_screen.dart';
import '../../features/resources/presentation/screens/resource_list_screen.dart';
import '../../features/resources/presentation/screens/resource_details_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../../features/reward/presentation/screens/reward_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';

import '../../features/profile/presentation/screens/settings/edit_profile_screen.dart';
import '../../features/profile/presentation/screens/settings/personal_info_screen.dart';
import '../../features/profile/presentation/screens/settings/security_screen.dart';
import '../../features/profile/presentation/screens/settings/notifications_screen.dart';
import '../../features/profile/presentation/screens/settings/help_screen.dart';
import '../../features/profile/presentation/screens/settings/about_screen.dart';

import 'main_scaffold.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) {
        return MainScaffold(child: child);
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/courses',
          builder: (context, state) => const CoursesScreen(),
        ),
        GoRoute(
          path: '/search',
          builder: (context, state) => const SearchScreen(),
        ),
        GoRoute(
          path: '/reward',
          builder: (context, state) => const RewardScreen(),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfileScreen(),
        ),
      ],
    ),
    GoRoute(
      path: '/courses/:id',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => CourseDetailsScreen(courseId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/resource-list/:category',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => ResourceListScreen(category: state.pathParameters['category']!),
    ),
    GoRoute(
      path: '/resources/:id',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => ResourceDetailsScreen(resourceId: state.pathParameters['id']!),
    ),

    // Profile settings routes
    GoRoute(path: '/profile/edit', parentNavigatorKey: _rootNavigatorKey, builder: (context, state) => const EditProfileScreen()),
    GoRoute(path: '/profile/personal-info', parentNavigatorKey: _rootNavigatorKey, builder: (context, state) => const PersonalInfoScreen()),
    GoRoute(path: '/profile/security', parentNavigatorKey: _rootNavigatorKey, builder: (context, state) => const SecurityScreen()),
    GoRoute(path: '/profile/notifications', parentNavigatorKey: _rootNavigatorKey, builder: (context, state) => const NotificationsScreen()),
    GoRoute(path: '/profile/help', parentNavigatorKey: _rootNavigatorKey, builder: (context, state) => const HelpScreen()),
    GoRoute(path: '/profile/about', parentNavigatorKey: _rootNavigatorKey, builder: (context, state) => const AboutScreen()),
  ],
);
