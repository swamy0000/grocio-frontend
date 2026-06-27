import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_radius.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../data/models/category_model.dart';

class StickyCategoryChips extends StatefulWidget {
  const StickyCategoryChips({
    super.key,
    required this.categories,
    this.onCategorySelected,
  });

  final List<CategoryModel> categories;
  final ValueChanged<CategoryModel>? onCategorySelected;

  @override
  State<StickyCategoryChips> createState() =>
      _StickyCategoryChipsState();
}

class _StickyCategoryChipsState
    extends State<StickyCategoryChips> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.categories.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      color: Colors.white,
      height: 62,
      alignment: Alignment.centerLeft,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: widget.categories.length,
        separatorBuilder: (_, __) =>
            const SizedBox(width: 10),
        itemBuilder: (_, index) {
          final category =
              widget.categories[index];

          final selected =
              index == _selectedIndex;

          return ChoiceChip(
            label: Text(category.name),
            selected: selected,
            onSelected: (_) {
              setState(() {
                _selectedIndex = index;
              });

              widget.onCategorySelected?.call(
                category,
              );
            },
            backgroundColor:
                Colors.grey.shade100,
            selectedColor:
                AppColors.primary,
            side: BorderSide.none,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                AppRadius.xl,
              ),
            ),
            labelStyle:
                AppTextStyles.bodySmall.copyWith(
              color: selected
                  ? Colors.white
                  : Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          );
        },
      ),
    );
  }
}