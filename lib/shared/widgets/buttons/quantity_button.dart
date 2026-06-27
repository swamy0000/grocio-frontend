import 'package:flutter/material.dart';

import '../../../core/theme/app_duration.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_tokens.dart';

class QuantityButton extends StatelessWidget {
  const QuantityButton({
    super.key,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
  });

  final int quantity;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ProductTokens.buttonWidth,
      height: ProductTokens.buttonHeight,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius:
              BorderRadius.circular(
            AppRadius.pill,
          ),
        ),
        child: Row(
          children: [

            Expanded(
              child: InkWell(
                borderRadius:
                    BorderRadius.circular(
                  AppRadius.pill,
                ),
                onTap: onRemove,
                child: const Icon(
                  Icons.remove_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),

            AnimatedSwitcher(
              duration: AppDuration.fast,
              child: Text(
                "$quantity",
                key: ValueKey(quantity),
                style:
                    AppTextStyles.bodyMedium.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            Expanded(
              child: InkWell(
                borderRadius:
                    BorderRadius.circular(
                  AppRadius.pill,
                ),
                onTap: onAdd,
                child: const Icon(
                  Icons.add_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}