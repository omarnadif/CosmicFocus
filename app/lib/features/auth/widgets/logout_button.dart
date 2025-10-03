import 'package:flutter/material.dart';
import '../../../shared/widgets/cosmic_button.dart';

class LogoutButton extends StatelessWidget {
  final VoidCallback onLogout;
  const LogoutButton({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return CosmicButton(
      text: '⏏  Logout',
      icon: Icons.logout_rounded,
      onPressed: onLogout,
      height: 52,
    );
  }
}
