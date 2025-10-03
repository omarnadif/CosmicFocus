import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

import 'core/constants/app_colors.dart';
import 'core/constants/app_typography.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/home/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  await dotenv.load(fileName: '.env');
  final supabaseUrl = dotenv.env['SUPABASE_URL']!;
  final supabaseAnonKey = dotenv.env['SUPABASE_ANON_KEY']!;

  await sb.Supabase.initialize(
    url: supabaseUrl,
    anonKey: supabaseAnonKey,
    debug: true,
  );

  runApp(const ProviderScope(child: CosmicFocusApp()));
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
      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});
  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  final _client = sb.Supabase.instance.client;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<sb.AuthState>(
      stream: _client.auth.onAuthStateChange,
      builder: (context, snapshot) {
        final session = snapshot.data?.session ?? _client.auth.currentSession;
        return session != null ? const HomeScreen() : const OnboardingScreen();
      },
    );
  }
}
