import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/constants/app_colors.dart';
import 'core/constants/app_typography.dart';
import 'features/onboarding/onboarding_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Status bar trasparente
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(
    const ProviderScope(
      child: CosmicFocusApp(),
    ),
  );
}

class CosmicFocusApp extends StatelessWidget {
  const CosmicFocusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cosmic Focus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.dark(
          primary: AppColors.primaryBlue,
          secondary: AppColors.primaryPurple,
          background: AppColors.deepSpace,
          surface: AppColors.cardBackground,
        ),
        scaffoldBackgroundColor: AppColors.deepSpace,
        fontFamily: 'Inter',
        textTheme: TextTheme(
          displayLarge: AppTypography.heroTitle,
          titleLarge: AppTypography.sectionTitle,
          bodyLarge: AppTypography.body,
          labelLarge: AppTypography.button,
        ),
        useMaterial3: true,
      ),
      home: const OnboardingScreen(),
    );
  }
}