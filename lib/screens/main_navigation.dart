import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/premium_theme.dart';
import '../models/predictor.dart';
import 'dashboard_screen.dart';
import 'prediction_screen.dart';

class MainNavigation extends StatefulWidget {
  final Predictor predictor;

  const MainNavigation({super.key, required this.predictor});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      DashboardScreen(predictor: widget.predictor),
      PredictionScreen(predictor: widget.predictor),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    
    return Scaffold(
      body: Stack(
        children: [
          // 1. Ambient Background Mesh Glows
          Positioned.fill(
            child: Container(
              color: PremiumTheme.background,
            ),
          ),
          // Top Left Indigo Glow Orb
          Positioned(
            top: -200,
            left: -200,
            width: 500,
            height: 500,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    PremiumTheme.primary.withOpacity(0.18),
                    PremiumTheme.primary.withOpacity(0.0),
                  ],
                ),
              ),
            ),
          ),
          // Center Right Purple Glow Orb
          Positioned(
            bottom: 100,
            right: -250,
            width: 600,
            height: 600,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    PremiumTheme.accentPurple.withOpacity(0.12),
                    PremiumTheme.accentPurple.withOpacity(0.0),
                  ],
                ),
              ),
            ),
          ),

          // 2. Active Screen Content
          Positioned.fill(
            child: IndexedStack(
              index: _currentIndex,
              children: _screens,
            ),
          ),

          // 3. Floating Glass Bottom Navigation Bar
          Positioned(
            left: PremiumTheme.space24,
            right: PremiumTheme.space24,
            bottom: bottomPadding > 0 ? bottomPadding : PremiumTheme.space24,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24.0),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 16.0, sigmaY: 16.0),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.03),
                    borderRadius: BorderRadius.circular(24.0),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.06),
                      width: 1.0,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildNavItem(
                        index: 0,
                        icon: Icons.dashboard_outlined,
                        activeIcon: Icons.dashboard_rounded,
                        label: 'Dashboard',
                      ),
                      _buildNavItem(
                        index: 1,
                        icon: Icons.analytics_outlined,
                        activeIcon: Icons.analytics_rounded,
                        label: 'Predictor',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required IconData activeIcon,
    required String label,
  }) {
    final bool isActive = _currentIndex == index;
    final color = isActive ? PremiumTheme.primary : PremiumTheme.textSecondary;

    return GestureDetector(
      onTap: () {
        if (_currentIndex != index) {
          setState(() {
            _currentIndex = index;
          });
        }
      },
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: PremiumTheme.animationDurationFast,
        curve: PremiumTheme.fluidCurve,
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        decoration: BoxDecoration(
          color: isActive ? PremiumTheme.primary.withOpacity(0.08) : Colors.transparent,
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isActive ? activeIcon : icon,
              color: color,
              size: 20.0,
            ),
            const SizedBox(width: 8.0),
            Text(
              label,
              style: PremiumTheme.bodyMedium.copyWith(
                color: color,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                fontSize: 13.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
