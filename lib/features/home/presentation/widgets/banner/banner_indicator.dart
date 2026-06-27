import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';

class BannerIndicator extends StatelessWidget {
  const BannerIndicator({
    super.key,
    required this.count,
    required this.current,
    this.activeColor = Colors.black,
  });

  final int count;
  final int current;
  final Color activeColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (index) {
          final selected = current == index;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 280),
            curve: Curves.easeOut,

            margin: const EdgeInsets.symmetric(horizontal: 3),

            width: selected ? 24 : 8,
            height: 6,

            decoration: BoxDecoration(
              color: selected
                  ? activeColor
                  : AppColors.grey300,
              borderRadius: BorderRadius.circular(50),
            ),
          );
        },
      ),
    );
  }
}