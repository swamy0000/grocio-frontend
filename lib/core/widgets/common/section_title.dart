import 'package:flutter/material.dart';

import '../../theme/app_text_styles.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({
    super.key,
    required this.title,
    this.action,
  });

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: AppTextStyles.headline3,
        ),
        const Spacer(),
        if (action != null) action!,
      ],
    );
  }
}