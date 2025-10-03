import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/auth_notifier.dart';
import '../../shared/widgets/pomodoro_timer.dart';
import '../auth/login_screen.dart';
import '../auth/widgets/logout_button.dart';


class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter, end: Alignment.bottomCenter,
            colors: [Color(0xFF0F0C29), Color(0xFF302B63), Color(0xFF24243E)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    // Header minimale
                    Row(
                      children: const [
                        Text('Mission Time', style: TextStyle(color: Colors.white70, fontSize: 16)),
                        Spacer(),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // TIMER
                    const PomodoroTimer(),

                    const Spacer(),

                    // LOGOUT
                    LogoutButton(
                      onLogout: () async {
                        await ref.read(authNotifierProvider.notifier).logout();
                        if (context.mounted) {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (_) => const LoginScreen()),
                                (_) => false,
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
