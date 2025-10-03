import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_typography.dart';
import '../../core/services/lottie_cache_manager.dart';
import '../../core/providers/auth_notifier.dart';
import '../../shared/utils/validators.dart';
import '../home/home_screen.dart';

import '../../shared/widgets/cosmic_text_field.dart';
import '../../shared/widgets/cosmic_button.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameC = TextEditingController();
  final _emailC = TextEditingController();
  final _passC = TextEditingController();
  final _confirmC = TextEditingController();
  bool _accept = true; // se vuoi forzare: metti false e blocca il submit

  @override
  void dispose() {
    _nameC.dispose();
    _emailC.dispose();
    _passC.dispose();
    _confirmC.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!_accept) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.errorRequiredField)),
      );
      return;
    }

    await ref.read(authNotifierProvider.notifier).register(
      _nameC.text.trim(),
      _emailC.text.trim(),
      _passC.text,
    );

    final s = ref.read(authNotifierProvider);
    if (s.status == AuthStatus.authenticated && mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
            (_) => false,
      );
    } else if (s.status == AuthStatus.idle && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.commonSuccess)),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authNotifierProvider);
    final isLoading = state.status == AuthStatus.loading;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft, end: Alignment.bottomRight,
          colors: [AppColors.deepSpace, AppColors.darkSpace, AppColors.midSpace, AppColors.lightSpace],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white70),
          ),
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Logo + testi
                      SizedBox(
                        height: 72,
                        width: 72,
                        child: LottieCacheManager.buildLottie(
                          path: 'assets/animations/astronaut_write.json',
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'COSMIC FOCUS',
                        style: AppTypography.body.copyWith(
                          color: Colors.white,
                          letterSpacing: 3,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        AppStrings.authRegisterSubtitle,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white.withOpacity(0.75)),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        AppStrings.authCreateAccountTitle,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Campi
                      CosmicTextField(
                        controller: _nameC,
                        label: AppStrings.authNameLabel,
                        hintText: 'Il tuo nome',
                        icon: Icons.person_rounded,
                        validator: Validators.notEmpty,
                      ),
                      const SizedBox(height: 16),

                      CosmicTextField(
                        controller: _emailC,
                        label: AppStrings.authEmailLabel,
                        hintText: 'astronauta@cosmic.space',
                        keyboardType: TextInputType.emailAddress,
                        icon: Icons.alternate_email_rounded,
                        validator: Validators.email,
                      ),
                      const SizedBox(height: 16),

                      CosmicTextField(
                        controller: _passC,
                        label: AppStrings.authPasswordLabel,
                        hintText: '••••••••••••••',
                        isPassword: true,
                        icon: Icons.lock_rounded,
                        validator: Validators.password,
                      ),
                      const SizedBox(height: 16),

                      CosmicTextField(
                        controller: _confirmC,
                        label: AppStrings.authConfirmPasswordLabel,
                        hintText: '••••••••••••••',
                        isPassword: true,
                        icon: Icons.lock_outline_rounded,
                        validator: (v) => Validators.confirmPassword(v, _passC.text),
                      ),
                      const SizedBox(height: 12),

                      // Checkbox termini — lasciata esattamente com’era nella tua versione
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Checkbox(
                            value: _accept,
                            onChanged: isLoading ? null : (v) => setState(() => _accept = v ?? false),
                            side: const BorderSide(color: Colors.white70),
                            checkColor: Colors.black,
                            activeColor: Colors.white,
                          ),
                          Expanded(
                            child: Text(
                              '${AppStrings.commonAccept} ${AppStrings.settingsTerms} & ${AppStrings.settingsPrivacy}',
                              style: const TextStyle(color: Colors.white70),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // CTA
                      CosmicButton(
                        text: '🚀 ${AppStrings.authRegister}',
                        onPressed: isLoading ? () {} : _submit,
                      ),

                      if (state.status == AuthStatus.error && state.message != null) ...[
                        const SizedBox(height: 12),
                        Text(state.message!, style: const TextStyle(color: Colors.redAccent)),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
