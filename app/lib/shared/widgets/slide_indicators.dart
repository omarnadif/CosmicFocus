import 'package:flutter/material.dart';

class SlideIndicators extends StatelessWidget {
  final int count;
  final int currentIndex;
  final Color activeColor;
  final Color inactiveColor;
  final double dotSize;
  final double expandedDotWidth;

  const SlideIndicators({
    super.key,
    required this.count,
    required this.currentIndex,
    this.activeColor = const Color(0xFF00D9FF),
    this.inactiveColor = Colors.white24,
    this.dotSize = 8,
    this.expandedDotWidth = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
            (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: currentIndex == index ? expandedDotWidth : dotSize,
          height: dotSize,
          decoration: BoxDecoration(
            color: currentIndex == index ? activeColor : inactiveColor,
            borderRadius: BorderRadius.circular(dotSize / 2),
          ),
        ),
      ),
    );
  }
}