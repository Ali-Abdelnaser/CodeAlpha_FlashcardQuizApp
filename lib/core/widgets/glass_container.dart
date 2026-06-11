import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:native_liquid_glass_flutter/native_liquid_glass_flutter.dart';
import '../constants/app_sizes.dart';

/// A custom glass-morphism container using native_liquid_glass_flutter.
/// Provides high-fidelity real-time rendering of frosted glass material design.
class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius,
    this.blur = AppSizes.blurSigma,
    this.opacity = AppSizes.glassOpacity,
    this.borderColor,
    this.onTap,
    this.width,
    this.height,
    this.gradient,
    this.boxShadow,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? borderRadius;
  final double blur;
  final double opacity;
  final Color? borderColor;
  final VoidCallback? onTap;
  final double? width;
  final double? height;
  final Gradient? gradient;
  final List<BoxShadow>? boxShadow;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final radius = borderRadius ?? AppSizes.radiusLarge;

    final effectiveBorderColor =
        borderColor ?? (isDark ? Colors.white.withOpacity(0.12) : Colors.white.withOpacity(0.45));

    final effectiveShadow = boxShadow ??
        [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.35)
                : Colors.black.withOpacity(0.04),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
        ];

    // Liquid Glass UI implementation using the library's LiquidGlassSurface
    final content = LiquidGlassSurface(
      margin: margin ?? EdgeInsets.zero,
      padding: padding ?? EdgeInsets.zero,
      width: width,
      height: height,
      configuration: LiquidGlassConfiguration(
        blurSigma: blur,
        tintOpacity: isDark ? 0.05 : 0.55,
        tintColor: isDark ? Colors.black : Colors.white,
        cornerRadius: radius,
        shadowOpacity: isDark ? 0.35 : 0.04,
        strokeOpacity: isDark ? 0.12 : 0.45,
      ),
      child: child,
    );

    if (onTap != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(radius),
          child: content,
        ),
      );
    }

    return content;
  }
}
