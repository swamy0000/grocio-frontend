import 'package:flutter/material.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_text_styles.dart';

enum ProductBadgeType {
  bestSeller,
  organic,
  fresh,
  newArrival,
  limited,
  chefPick,
  hotDeal,
}

class ProductBadge extends StatelessWidget {
  const ProductBadge({
    super.key,
    required this.text,
  });

  final String text;

  Color _backgroundColor() {
    switch (text.toUpperCase()) {
      case "BEST SELLER":
        return Colors.black;

      case "ORGANIC":
        return Colors.green.shade700;

      case "NEW":
        return Colors.blue.shade700;

      case "LIMITED":
        return Colors.orange.shade700;

      case "CHEF PICK":
        return Colors.deepPurple;

      case "HOT DEAL":
        return Colors.red.shade700;

      default:
        return Colors.black;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (text.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _backgroundColor(),
        borderRadius: BorderRadius.circular(
          AppRadius.pill,
        ),
      ),
      child: Text(
        text
            .toLowerCase()
            .split(' ')
            .map((e) =>
                e[0].toUpperCase() + e.substring(1))
            .join(' '),
        style: AppTextStyles.caption.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          letterSpacing: .15,
        ),
      ),
    );
  }
}