import 'package:flutter/material.dart';

import '../../../../../core/theme/app_spacing.dart';
import '../../../data/models/category_model.dart';

import '../../../../../shared/widgets/common/app_card.dart';
import '../../../../../shared/widgets/network/app_network_image.dart';

class CategoryChip extends StatelessWidget {
  const CategoryChip({
    super.key,
    required this.category,
    this.onTap,
  });

  final CategoryModel category;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 92,
      child: AppCard(
        padding: const EdgeInsets.all(12),
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: AppNetworkImage(
                imageUrl: category.imageUrl,
                fit: BoxFit.contain,
                backgroundColor: Colors.transparent,
              ),
            ),

            const SizedBox(
              height: AppSpacing.sm,
            ),

            Text(
              category.name,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}