import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

/// A gradient button following Lumina Academy design system
/// Features:
/// - Gradient fill (135° from primary to primary_container)
/// - Ambient shadow effect
/// - Smooth transitions and hover state
class GradientButton extends StatefulWidget {
  final VoidCallback onPressed;
  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
  final double shadowBlur;

  const GradientButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
    this.borderRadius = const BorderRadius.all(Radius.circular(12)),
    this.shadowBlur = 24,
  });

  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.98).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleHoverChange(bool isHovered) {
    setState(() => _isHovered = isHovered);
    if (isHovered) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _handleHoverChange(true),
      onExit: (_) => _handleHoverChange(false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Container(
            padding: widget.padding,
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient(),
              borderRadius: widget.borderRadius,
              boxShadow: _isHovered
                  ? AppTheme.ambientShadow(
                      blurRadius: widget.shadowBlur + 8,
                      opacity: 0.12,
                    )
                  : AppTheme.ambientShadow(blurRadius: widget.shadowBlur),
            ),
            child: DefaultTextStyle(
              style: TextStyle(color: AppTheme.onPrimary),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}
