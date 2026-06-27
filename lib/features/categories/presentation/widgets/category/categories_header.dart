import 'package:flutter/material.dart';

import '../../../../../core/theme/app_text_styles.dart';

class CategoriesHeader extends StatelessWidget {
  const CategoriesHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Text('Categories', style: AppTextStyles.headline1);
  }
}
