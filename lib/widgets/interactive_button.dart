import 'package:flutter/material.dart';
import '../theme/premium_theme.dart';

class InteractiveButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool isLoading;
  final Color? buttonColor;
  final List<Color>? gradientColors;

  const InteractiveButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.buttonColor,
    this.gradientColors,
  });

  @override
  State<InteractiveButton> createState() => _InteractiveButtonState();
}

class _InteractiveButtonState extends State<InteractiveButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final defaultGradients = widget.gradientColors ?? [
      PremiumTheme.primary,
      PremiumTheme.primaryGlow
    ];

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.isLoading ? null : widget.onPressed,
      child: AnimatedScale(
        scale: _isPressed ? 0.97 : 1.0,
        duration: PremiumTheme.animationDurationFast,
        curve: Curves.easeOutCubic,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: PremiumTheme.space24,
            vertical: PremiumTheme.space12,
          ),
          decoration: BoxDecoration(
            color: widget.gradientColors == null ? widget.buttonColor : null,
            gradient: widget.buttonColor == null ? LinearGradient(
              colors: defaultGradients,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ) : null,
            borderRadius: BorderRadius.circular(30.0),
            boxShadow: [
              BoxShadow(
                color: (widget.buttonColor ?? defaultGradients.first).withOpacity(0.25),
                blurRadius: 16.0,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.isLoading) ...[
                const SizedBox(
                  width: 18.0,
                  height: 18.0,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.0,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
                const SizedBox(width: PremiumTheme.space12),
              ],
              Text(
                widget.label,
                style: PremiumTheme.buttonText,
              ),
              if (widget.icon != null && !widget.isLoading) ...[
                const SizedBox(width: PremiumTheme.space12),
                // Trailing circle containing the icon (Button-in-Button architecture)
                Container(
                  width: 24.0,
                  height: 24.0,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    widget.icon,
                    size: 12.0,
                    color: Colors.white,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
