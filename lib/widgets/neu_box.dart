import 'package:flutter/material.dart';
import '../core/constants.dart';

/// Reusable Neumorphic Container Widget
///
/// Widget ini membuat container dengan efek neumorphic (timbul/tertekam)
/// Digunakan sebagai base untuk semua komponen UI dalam aplikasi
class NeuBox extends StatelessWidget {
  final Widget child;
  final bool isPressed;
  final bool isEnabled;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final VoidCallback? onTap;
  final bool isInset; // Untuk text field atau elemen yang "masuk ke dalam"

  const NeuBox({
    super.key,
    required this.child,
    this.isPressed = false,
    this.isEnabled = true,
    this.borderRadius,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.backgroundColor,
    this.onTap,
    this.isInset = false,
  });

  @override
  Widget build(BuildContext context) {
    // Tentukan shadow berdasarkan state
    List<BoxShadow> shadow;
    if (isInset) {
      shadow = NeuShadow.inset;
    } else if (isPressed) {
      shadow = NeuShadow.pressed;
    } else {
      shadow = NeuShadow.raised;
    }

    // Container decoration
    final decoration = BoxDecoration(
      color: backgroundColor ?? AppColors.surface,
      borderRadius: borderRadius ?? BorderRadius.circular(AppSizes.radiusLarge),
      boxShadow: isEnabled ? shadow : NeuShadow.subtle,
    );

    // Jika ada onTap, wrap dengan GestureDetector
    final content = Container(
      width: width,
      height: height,
      margin: margin,
      padding: padding,
      decoration: decoration,
      child: child,
    );

    if (onTap != null && isEnabled) {
      return GestureDetector(
        onTap: onTap,
        child: content,
      );
    }

    return content;
  }
}

/// Neumorphic Button dengan animasi press
class NeuButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double? height;
  final bool isPrimary; // Jika true, gunakan gradient accent

  const NeuButton({
    super.key,
    required this.child,
    this.onPressed,
    this.backgroundColor,
    this.borderRadius,
    this.padding,
    this.width,
    this.height,
    this.isPrimary = false,
  });

  @override
  State<NeuButton> createState() => _NeuButtonState();
}

class _NeuButtonState extends State<NeuButton>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppAnimations.fastDuration,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEnabled = widget.onPressed != null;

    // Background color untuk primary button
    Color? bgColor;
    if (widget.isPrimary && isEnabled) {
      bgColor = null; // Will use gradient
    } else {
      bgColor = widget.backgroundColor ?? AppColors.surface;
    }

    return GestureDetector(
      onTapDown: isEnabled
          ? (_) {
              setState(() => _isPressed = true);
              _animationController.forward();
            }
          : null,
      // FIXED: NeuButton uses 'onPressed' parameter
      onTapUp: isEnabled
          ? (_) {
              setState(() => _isPressed = false);
              _animationController.reverse();
              widget.onPressed?.call();
            }
          : null,
      onTapCancel: isEnabled
          ? () {
              setState(() => _isPressed = false);
              _animationController.reverse();
            }
          : null,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: NeuBox(
          isPressed: _isPressed,
          isEnabled: isEnabled,
          borderRadius: widget.borderRadius,
          padding: widget.padding,
          width: widget.width,
          height: widget.height,
          backgroundColor: bgColor,
          onTap: isEnabled ? widget.onPressed : null,
          child: widget.isPrimary && isEnabled
              ? _buildPrimaryButton()
              : widget.child,
        ),
      ),
    );
  }

  Widget _buildPrimaryButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryAccent,
            AppColors.secondaryAccent,
          ],
        ),
        borderRadius: widget.borderRadius ?? BorderRadius.circular(AppSizes.radiusMedium),
      ),
      child: Center(child: widget.child),
    );
  }
}

/// Neumorphic Icon Button (circular)
class NeuIconButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? iconColor;
  final double? size;
  final bool isPrimary;

  const NeuIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.iconColor,
    this.size,
    this.isPrimary = false,
  });

  @override
  State<NeuIconButton> createState() => _NeuIconButtonState();
}

class _NeuIconButtonState extends State<NeuIconButton>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppAnimations.fastDuration,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEnabled = widget.onPressed != null;
    final iconColor = widget.iconColor ??
        (widget.isPrimary ? AppColors.textPrimary : AppColors.textSecondary);

    return GestureDetector(
      onTapDown: isEnabled
          ? (_) {
              setState(() => _isPressed = true);
              _animationController.forward();
            }
          : null,
      // FIXED: NeuIconButton uses 'onPressed' parameter
      onTapUp: isEnabled
          ? (_) {
              setState(() => _isPressed = false);
              _animationController.reverse();
              widget.onPressed?.call();
            }
          : null,
      onTapCancel: isEnabled
          ? () {
              setState(() => _isPressed = false);
              _animationController.reverse();
            }
          : null,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: NeuBox(
          isPressed: _isPressed,
          isEnabled: isEnabled,
          borderRadius: BorderRadius.circular(widget.size ?? AppSizes.iconLarge),
          padding: const EdgeInsets.all(AppSizes.paddingSmall),
          onTap: isEnabled ? widget.onPressed : null,
          child: Icon(
            widget.icon,
            color: iconColor,
            size: (widget.size ?? AppSizes.iconMedium) * 0.6,
          ),
        ),
      ),
    );
  }
}

/// Neumorphic Card dengan onTap effect
class NeuCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? borderRadius;

  const NeuCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.margin,
    this.borderRadius,
  });

  @override
  State<NeuCard> createState() => _NeuCardState();
}

class _NeuCardState extends State<NeuCard>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppAnimations.fastDuration,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.98).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEnabled = widget.onTap != null;

    return GestureDetector(
      onTapDown: isEnabled
          ? (_) {
              setState(() => _isPressed = true);
              _animationController.forward();
            }
          : null,
      // FIXED: NeuCard uses 'onTap' not 'onPressed'
      onTapUp: isEnabled
          ? (_) {
              setState(() => _isPressed = false);
              _animationController.reverse();
              widget.onTap?.call();
            }
          : null,
      onTapCancel: isEnabled
          ? () {
              setState(() => _isPressed = false);
              _animationController.reverse();
            }
          : null,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: NeuBox(
          isPressed: _isPressed,
          isEnabled: true,
          borderRadius: widget.borderRadius,
          padding: widget.padding ?? const EdgeInsets.all(AppSizes.paddingMedium),
          margin: widget.margin,
          onTap: isEnabled ? widget.onTap : null,
          child: widget.child,
        ),
      ),
    );
  }
}
