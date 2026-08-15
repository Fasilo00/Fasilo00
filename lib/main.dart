import "core/theme/app_theme.dart";
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/routing/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Firebase.initializeApp() will be called here once properly configured
  // For now, we will just run the app
  runApp(
    const ProviderScope(
      child: StudyRiseApp(),
    ),
  );
}

class StudyRiseApp extends StatelessWidget {
  const StudyRiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'StudyRise',
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
    );
  }
}
