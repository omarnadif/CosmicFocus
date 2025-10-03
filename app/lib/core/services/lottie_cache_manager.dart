import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

// Gestore della cache per le animazioni Lottie
class LottieCacheManager {
  // Singleton instance
  static final LottieCacheManager _instance = LottieCacheManager._internal();
  factory LottieCacheManager() => _instance;
  LottieCacheManager._internal();

  // Cache per le composizioni Lottie
  final Map<String, LottieComposition?> _cache = {};

  // Flag per evitare pre-caricamenti multipli
  bool _isPreloading = false;

  // Lista delle animazioni da pre-caricare
  static const List<String> _animationPaths = [
    'assets/animations/astronaut_rocket.json',
    'assets/animations/planet_animation.json',
    'assets/animations/astronaut_reward.json',
    'assets/animations/astronaut_write.json',
  ];

  // Metodo per pre-caricare le animazioni
  Future<void> preloadAnimations(BuildContext context) async {
    if (_isPreloading || _cache.length == _animationPaths.length) return;

    _isPreloading = true;

    // Carica in background senza attendere
    Future.microtask(() async {
      for (final path in _animationPaths) {
        if (!_cache.containsKey(path)) {
          try {
            final composition = await AssetLottie(path).load();
            _cache[path] = composition;
            debugPrint('✓ Animazione precaricata: $path');
          } catch (e) {
            _cache[path] = null;
            debugPrint('✗ Errore caricamento $path: $e');
          }
        }
      }
      _isPreloading = false;
    });
  }

  // Widget per visualizzare Lottie con cache
  static Widget buildLottie({
    required String path,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    bool repeat = true,
    bool animate = true,
  }) {
    final composition = LottieCacheManager()._cache[path];

    // Se abbiamo la composizione cached, usala
    if (composition != null) {
      return Lottie(
        composition: composition,
        width: width,
        height: height,
        fit: fit,
        repeat: repeat,
        animate: animate,
      );
    }

    // Altrimenti carica direttamente dall'asset
    // Il sistema di cache di Lottie gestirà comunque il caching interno
    return Lottie.asset(
      path,
      width: width,
      height: height,
      fit: fit,
      repeat: repeat,
      animate: animate,
      errorBuilder: (context, error, stackTrace) {
        // Fallback in caso di errore
        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.animation,
            color: Colors.white.withOpacity(0.3),
            size: 40,
          ),
        );
      },
    );
  }

  //Pulisce la cache
  void clearCache() {
    _cache.clear();
    _isPreloading = false;
  }
}