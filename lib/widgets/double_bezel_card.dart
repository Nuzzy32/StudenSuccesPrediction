import 'package:flutter/material.dart';
import '../theme/premium_theme.dart';

class DoubleBezelCard extends StatelessWidget {
  final Widget child;
  final double padding;
  final double outerRadius;
  final Color? outerBg;
  final Color? innerBg;
  final Border? outerBorder;
  final double innerPadding;

  const DoubleBezelCard({
    super.key,
    required this.child,
    this.padding = 6.0,
    this.outerRadius = 24.0,
    this.outerBg,
    this.innerBg,
    this.outerBorder,
    this.innerPadding = 16.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: outerBg ?? Colors.white.withOpacity(0.02),
        borderRadius: BorderRadius.circular(outerRadius),
        border: outerBorder ?? Border.all(
          color: Colors.white.withOpacity(0.05),
          width: 1.0,
        ),
      ),
      child: Container(
        padding: EdgeInsets.all(innerPadding),
        decoration: BoxDecoration(
          color: innerBg ?? PremiumTheme.surfaceInner,
          borderRadius: BorderRadius.circular(mathMax(4.0, outerRadius - padding)),
          boxShadow: [
            // Inner ambient shadow simulating hardware depth
            BoxShadow(
              color: Colors.white.withOpacity(0.01),
              offset: const Offset(0, 1),
              blurRadius: 0,
              spreadRadius: 1,
            ),
          ],
        ),
        child: child,
      ),
    );
  }

  double mathMax(double a, double b) => a > b ? a : b;
}
