import 'package:flutter/material.dart';
import 'package:cosmic_focus/core/constants/app_strings.dart';
import 'package:cosmic_focus/core/services/lottie_cache_manager.dart';
import 'package:cosmic_focus/shared/widgets/cosmic_button.dart';
import 'package:cosmic_focus/shared/widgets/slide_indicators.dart';
import 'package:cosmic_focus/shared/widgets/slide_widget.dart';
import 'package:cosmic_focus/shared/widgets/social_login_row.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../shared/widgets/language_selector.dart';
import 'widgets/onboarding_content.dart';

// Schermata di onboarding con PageView e animazioni Lottie
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  List<Map<String, String>> get _slides => [
    {
      'image': 'rocket',
      'title': AppStrings.onboardingSlide1Title,
      'subtitle': AppStrings.onboardingSlide1Subtitle,
      'description': AppStrings.onboardingSlide1Description,
    },
    {
      'image': 'planets',
      'title': AppStrings.onboardingSlide2Title,
      'subtitle': AppStrings.onboardingSlide2Subtitle,
      'description': AppStrings.onboardingSlide2Description,
    },
    {
      'image': 'trophy',
      'title': AppStrings.onboardingSlide3Title,
      'subtitle': AppStrings.onboardingSlide3Subtitle,
      'description': AppStrings.onboardingSlide3Description,
    },
  ];

  @override
  void initState() {
    super.initState();

    // Pre-carica le animazioni in background
    LottieCacheManager().preloadAnimations(context);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  void _handleContinue() {
    if (_currentPage == _slides.length - 1) {
      // Vai alla home
      _navigateToHome();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _navigateToHome() {
    // TODO: Naviga alla home
    print('Navigate to home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepSpace,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      children: [

                        // Language Selector in alto a destra
                        Align(
                          alignment: Alignment.topRight,
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: LanguageSelectorInline(
                              onLanguageChanged: () {
                                // Ricostruisci la UI quando cambia la lingua
                                setState(() {});
                              },
                            ),
                          ),
                        ),

                        // PageView con slides
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.5,
                          child: PageView.builder(
                            controller: _pageController,
                            onPageChanged: _onPageChanged,
                            itemCount: _slides.length,
                            physics: const BouncingScrollPhysics(),
                            allowImplicitScrolling: true,
                            itemBuilder: (context, index) {
                              final slide = _slides[index];
                              return SlideWidget(
                                child: OnboardingContent(
                                  imagePath: slide['image']!,
                                  title: slide['title']!,
                                  subtitle: slide['subtitle']!,
                                  description: slide['description']!,
                                ),
                              );
                            },
                          ),
                        ),

                        // Indicatori
                        SlideIndicators(
                          count: _slides.length,
                          currentIndex: _currentPage,
                        ),

                        const SizedBox(height: 24),

                        // Spazio flessibile
                        const Spacer(),

                        // Bottone principale - sempre "Continua con email"
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: CosmicButton(
                            text: AppStrings.onboardingContinueEmail,
                            icon: Icons.email,
                            onPressed: _handleContinue,
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Social login
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: SocialLoginRow(
                            onGoogleTap: () {
                              print('Google login');
                            },
                            onAppleTap: () {
                              print('Apple login');
                            },
                          ),
                        ),

                        // Terms
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Text(
                            AppStrings.onboardingTerms,
                            textAlign: TextAlign.center,
                            style: AppTypography.body.copyWith(
                              color: AppColors.textTertiary,
                              fontSize: 11,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}