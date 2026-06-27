import 'package:flutter/material.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

class CouponInput extends StatefulWidget {
  const CouponInput({
    super.key,
    this.initialCode = "",
    this.errorText,
    this.isLoading = false,
    required this.onApply,
  });

  final String initialCode;

  final String? errorText;

  final bool isLoading;

  final ValueChanged<String> onApply;

  @override
  State<CouponInput> createState() =>
      _CouponInputState();
}

class _CouponInputState
    extends State<CouponInput> {
  late final TextEditingController
  _controller;

  @override
  void initState() {
    super.initState();

    _controller = TextEditingController(
      text: widget.initialCode,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _apply() {
    final code =
        _controller.text.trim().toUpperCase();

    if (code.isEmpty) {
      return;
    }

    widget.onApply(code);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Text(
          "Have a coupon code?",
          style: AppTextStyles.title3,
        ),

        const SizedBox(
          height: AppSpacing.md,
        ),

        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                textCapitalization:
                    TextCapitalization.characters,
                textInputAction:
                    TextInputAction.done,
                onSubmitted: (_) => _apply(),
                decoration: InputDecoration(
                  hintText:
                      "Enter coupon code",

                  errorText:
                      widget.errorText,

                  border:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(
                      AppRadius.md,
                    ),
                  ),

                  focusedBorder:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(
                      AppRadius.md,
                    ),
                  ),

                  contentPadding:
                      const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 14,
                  ),
                ),
              ),
            ),

            const SizedBox(
              width: AppSpacing.md,
            ),

            SizedBox(
              height: 52,
              child: FilledButton(
                onPressed: widget.isLoading
                    ? null
                    : _apply,
                child: widget.isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child:
                            CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        "Apply",
                      ),
              ),
            ),
          ],
        ),

        const SizedBox(
          height: AppSpacing.sm,
        ),

        Text(
          "Coupon codes are not case-sensitive.",
          style:
              AppTextStyles.bodySmall,
        ),
      ],
    );
  }
}