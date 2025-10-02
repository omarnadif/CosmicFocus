import 'package:flutter/material.dart';

class SocialLoginRow extends StatelessWidget {
  final VoidCallback? onGoogleTap;
  final VoidCallback? onAppleTap;
  final double spacing;
  final double buttonHeight;

  const SocialLoginRow({
    super.key,
    this.onGoogleTap,
    this.onAppleTap,
    this.spacing = 16,
    this.buttonHeight = 50,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _SocialButton(
            onTap: onGoogleTap ?? () {},
            backgroundColor: Colors.white.withOpacity(0.1),
            child: Image.asset(
              'assets/icons/logo_google.png',
              width: 24,
              height: 24,
            ),
          ),
        ),
        SizedBox(width: spacing),
        Expanded(
          child: _SocialButton(
            onTap: onAppleTap ?? () {},
            backgroundColor: Colors.white.withOpacity(0.1),
            child: const Icon(
              Icons.apple,
              color: Colors.white,
              size: 26,
            ),
          ),
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;
  final Color backgroundColor;

  const _SocialButton({
    required this.onTap,
    required this.child,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(25),
          child: Center(
            child: child,
          ),
        ),
      ),
    );
  }
}