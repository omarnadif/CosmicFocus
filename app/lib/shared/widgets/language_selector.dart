import 'package:flutter/material.dart';
import 'package:cosmic_focus/core/constants/app_strings.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageSelectorInline extends StatefulWidget {
  final VoidCallback? onLanguageChanged;
  final double height;

  const LanguageSelectorInline({
    super.key,
    this.onLanguageChanged,
    this.height = 36,
  });

  @override
  State<LanguageSelectorInline> createState() => _LanguageSelectorInlineState();
}

class _LanguageSelectorInlineState extends State<LanguageSelectorInline>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _expandAnimation;
  String _currentLanguage = 'it';
  bool _isExpanded = false;

  final List<Map<String, dynamic>> _languages = [
    {'code': 'it', 'flag': '🇮🇹', 'label': 'ITA'},
    {'code': 'fr', 'flag': '🇫🇷', 'label': 'FRA'},
    {'code': 'en', 'flag': '🇬🇧', 'label': 'ENG'},
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    _loadSavedLanguage();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _loadSavedLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedLanguage = prefs.getString('selected_language') ?? 'it';
      if (mounted) {
        setState(() {
          _currentLanguage = savedLanguage;
          AppStrings.currentLanguage = savedLanguage;
        });
      }
    } catch (e) {
      debugPrint('Error loading language: $e');
    }
  }

  Future<void> _selectLanguage(String languageCode) async {
    if (languageCode == _currentLanguage && _isExpanded) {
      _toggleExpanded();
      return;
    }

    if (languageCode != _currentLanguage) {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('selected_language', languageCode);

        if (mounted) {
          setState(() {
            _currentLanguage = languageCode;
            AppStrings.currentLanguage = languageCode;
          });

          widget.onLanguageChanged?.call();
        }
      } catch (e) {
        debugPrint('Error saving language: $e');
      }
    }

    if (_isExpanded) {
      _toggleExpanded();
    }
  }

  void _toggleExpanded() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  Map<String, dynamic> get _currentLanguageData {
    return _languages.firstWhere(
          (lang) => lang['code'] == _currentLanguage,
      orElse: () => _languages.first,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _expandAnimation,
      builder: (context, child) {
        // Calcola la larghezza in base allo stato di espansione
        final double collapsedWidth = widget.height * 2.2;
        final double expandedWidth = widget.height * 5.5;
        final double currentWidth = collapsedWidth +
            (expandedWidth - collapsedWidth) * _expandAnimation.value;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: currentWidth,
          height: widget.height,
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.height / 2),
            color: Colors.white.withOpacity(0.08),
            border: Border.all(
              color: Colors.white.withOpacity(0.15),
              width: 1,
            ),
          ),
          child: Stack(
            children: [

              Positioned(
                left: 0,
                child: GestureDetector(
                  onTap: _toggleExpanded,
                  child: Container(
                    height: widget.height - 4,
                    padding: EdgeInsets.symmetric(
                      horizontal: widget.height * 0.25,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular((widget.height - 4) / 2),
                      color: Colors.white.withOpacity(0.15),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _currentLanguageData['flag'],
                            style: TextStyle(
                              fontSize: widget.height * 0.45,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _currentLanguageData['label'],
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                          ),

                          // Icona per indicare che è espandibile
                          AnimatedRotation(
                            turns: _isExpanded ? 0.5 : 0,
                            duration: const Duration(milliseconds: 300),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 4),
                              child: Icon(
                                Icons.chevron_left,
                                size: 14,
                                color: Colors.white.withOpacity(0.7),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              if (_isExpanded)
                Positioned(
                  right: 0,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: _languages
                        .where((lang) => lang['code'] != _currentLanguage)
                        .map((language) {
                      return GestureDetector(
                        onTap: () => _selectLanguage(language['code']),
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 200),
                          opacity: _expandAnimation.value,
                          child: Container(
                            height: widget.height - 4,
                            padding: EdgeInsets.symmetric(
                              horizontal: widget.height * 0.25,
                            ),
                            child: Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    language['flag'],
                                    style: TextStyle(
                                      fontSize: widget.height * 0.45,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    language['label'],
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.white.withOpacity(0.8),
                                      fontWeight: FontWeight.normal,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
