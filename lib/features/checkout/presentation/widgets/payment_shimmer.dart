import 'package:flutter/material.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';

class PaymentShimmer extends StatefulWidget {
  const PaymentShimmer({super.key});

  @override
  State<PaymentShimmer> createState() =>
      _PaymentShimmerState();
}

class _PaymentShimmerState
    extends State<PaymentShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 1300,
      ),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return ListView(
          padding: const EdgeInsets.all(
            AppSpacing.lg,
          ),
          children: [
            _amountCard(),

            const SizedBox(height: 28),

            ...List.generate(
              5,
              (_) => Padding(
                padding:
                    const EdgeInsets.only(
                  bottom: AppSpacing.md,
                ),
                child: _paymentTile(),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _amountCard() {
    return _card(
      height: 155,
    );
  }

  Widget _paymentTile() {
    return _card(
      height: 88,
    );
  }

  Widget _card({
    required double height,
  }) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius:
            BorderRadius.circular(
          AppRadius.lg,
        ),
      ),
    );
  }
}