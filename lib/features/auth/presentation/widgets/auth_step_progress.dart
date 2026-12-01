import 'package:atlas_mobile_pi1/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Cápsulas de progresso dos fluxos de auth em etapas.
class AuthStepProgress extends StatelessWidget {
  const AuthStepProgress({
    super.key,
    required this.total,
    required this.current,
  });

  final int total;
  final int current;

  @override
  Widget build(BuildContext context) {
    final inactive = AppColors.textSecondary(context).withValues(alpha: 0.45);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < total; i++) ...[
          if (i > 0) const SizedBox(width: 6),
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            width: i == current ? 22 : 14,
            height: 4,
            decoration: BoxDecoration(
              color: i <= current ? AppColors.accentOf(context) : inactive,
              borderRadius: BorderRadius.circular(99),
            ),
          ),
        ],
      ],
    );
  }
}
