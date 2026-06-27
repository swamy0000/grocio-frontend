import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

class SuccessAnimation extends StatefulWidget {
  const SuccessAnimation({
    super.key,
    this.title = "Order Confirmed",
    this.subtitle =
        "Your order has been placed successfully.",
  });

  final String title;
  final String subtitle;

  @override
  State<SuccessAnimation> createState() =>
      _SuccessAnimationState();
}

class _SuccessAnimationState
    extends State<SuccessAnimation>
    with TickerProviderStateMixin {
  late final AnimationController _scaleController;
  late final AnimationController _checkController;

  late final Animation<double> _scaleAnimation;
  late final Animation<double> _checkAnimation;

  @override
  void initState() {
    super.initState();

    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 500,
      ),
    );

    _checkController = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 350,
      ),
    );

    _scaleAnimation = CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    );

    _checkAnimation = CurvedAnimation(
      parent: _checkController,
      curve: Curves.easeOut,
    );

    _playAnimation();
  }

  Future<void> _playAnimation() async {
    await _scaleController.forward();

    await Future.delayed(
      const Duration(milliseconds: 120),
    );

    if (!mounted) return;

    _checkController.forward();
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _checkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ScaleTransition(
          scale: _scaleAnimation,
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              shape: BoxShape.circle,
            ),
            child: ScaleTransition(
              scale: _checkAnimation,
              child: Icon(
                Icons.check_rounded,
                size: 72,
                color: Colors.green.shade700,
              ),
            ),
          ),
        ),

        const SizedBox(
          height: AppSpacing.xl,
        ),

        Text(
          widget.title,
          textAlign: TextAlign.center,
          style: AppTextStyles.headline3.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(
          height: AppSpacing.sm,
        ),

        Text(
          widget.subtitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}