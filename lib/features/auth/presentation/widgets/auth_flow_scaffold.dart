import 'package:atlas_mobile_pi1/core/l10n/l10n_ext.dart';
import 'package:atlas_mobile_pi1/core/theme/app_colors.dart';
import 'package:atlas_mobile_pi1/core/theme/app_radii.dart';
import 'package:atlas_mobile_pi1/core/theme/app_spacing.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/widgets/auth_step_progress.dart';
import 'package:atlas_mobile_pi1/ui/components/app_action_button.dart';
import 'package:flutter/material.dart';

int _authActionScaleSteps(double width) {
  if (width >= 360) return 0;
  if (width >= 320) return 1;
  return 2;
}

AppActionButtonSize _scaleDown(AppActionButtonSize preferred, int steps) {
  final index = (preferred.index - steps)
      .clamp(0, AppActionButtonSize.values.length - 1);
  return AppActionButtonSize.values[index];
}

/// Shell de tela cheia para login, cadastro e perfil em etapas.
class AuthFlowScaffold extends StatelessWidget {
  const AuthFlowScaffold({
    super.key,
    required this.stepCount,
    required this.stepIndex,
    required this.title,
    required this.subtitle,
    required this.body,
    required this.primaryLabel,
    required this.onPrimary,
    this.onBack,
    this.footer,
    this.belowPrimary,
    this.secondaryLabel,
    this.onSecondary,
    this.inlineLabel,
    this.onInline,
    this.inlineIcon,
    this.primaryIcon = Icons.arrow_forward_rounded,
    this.showProgress = true,
    this.primaryLoading = false,
    this.secondarySize = AppActionButtonSize.md,
    this.inlineSize = AppActionButtonSize.lg,
    this.primarySize = AppActionButtonSize.lg,
  });

  final int stepCount;
  final int stepIndex;
  final String title;
  final String subtitle;
  final Widget body;
  final String primaryLabel;
  final VoidCallback? onPrimary;
  final VoidCallback? onBack;
  final Widget? footer;
  final Widget? belowPrimary;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  /// Pill grande secundário, no grupo da esquerda.
  final String? inlineLabel;
  final VoidCallback? onInline;
  final IconData? inlineIcon;
  final IconData primaryIcon;
  final bool showProgress;
  final bool primaryLoading;
  final AppActionButtonSize secondarySize;
  final AppActionButtonSize inlineSize;
  final AppActionButtonSize primarySize;

  @override
  Widget build(BuildContext context) {
    final showHeader = onBack != null || showProgress;
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    final blockGap = keyboardOpen ? 12.0 : 28.0;
    const backSlot = AppSpacing.minTouch;
    final hasLeftActions = inlineLabel != null || belowPrimary != null;

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final scaleSteps = _authActionScaleSteps(constraints.maxWidth);
                final effectivePrimary = _scaleDown(primarySize, scaleSteps);
                final effectiveInline = _scaleDown(inlineSize, scaleSteps);
                final effectiveSecondary =
                    _scaleDown(secondarySize, scaleSteps);
                final actionGap = scaleSteps >= 2 ? 6.0 : 8.0;

                return SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (showHeader) ...[
                              Row(
                                children: [
                                  SizedBox(
                                    width: backSlot,
                                    height: backSlot,
                                    child: onBack == null
                                        ? null
                                        : IconButton(
                                            tooltip: context.l10n.signUpBack,
                                            onPressed: onBack,
                                            padding: EdgeInsets.zero,
                                            constraints: const BoxConstraints(
                                              minWidth: AppSpacing.minTouch,
                                              minHeight: AppSpacing.minTouch,
                                            ),
                                            icon: Icon(
                                              Icons.arrow_back_rounded,
                                              size: 24,
                                              color: AppColors.textPrimary(
                                                context,
                                              ),
                                            ),
                                          ),
                                  ),
                                  Expanded(
                                    child: showProgress
                                        ? AuthStepProgress(
                                            total: stepCount,
                                            current: stepIndex,
                                          )
                                        : const SizedBox.shrink(),
                                  ),
                                  const SizedBox(
                                    width: backSlot,
                                    height: backSlot,
                                  ),
                                ],
                              ),
                              SizedBox(height: blockGap),
                            ],
                            Text(
                              title,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                    fontSize: 30,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.5,
                                    height: 1.15,
                                    color: AppColors.textPrimary(context),
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              subtitle,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: 17,
                                    color: AppColors.textSecondary(context),
                                    height: 1.4,
                                  ),
                            ),
                            SizedBox(height: blockGap),
                            body,
                            if (footer != null) ...[
                              const SizedBox(height: 12),
                              footer!,
                            ],
                            const Spacer(),
                            SizedBox(height: keyboardOpen ? 12 : 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                if (hasLeftActions)
                                  Flexible(
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (inlineLabel != null)
                                            FittedBox(
                                              fit: BoxFit.scaleDown,
                                              alignment: Alignment.centerLeft,
                                              child: AppActionButton(
                                                label: inlineLabel!,
                                                icon: inlineIcon,
                                                onTap: onInline,
                                                outlined: true,
                                                shrinkWrap: true,
                                                bold: true,
                                                size: effectiveInline,
                                                borderRadius: AppRadii.pill,
                                              ),
                                            ),
                                          if (belowPrimary != null &&
                                              inlineLabel != null)
                                            SizedBox(height: actionGap),
                                          if (belowPrimary != null)
                                            belowPrimary!,
                                        ],
                                      ),
                                    ),
                                  )
                                else
                                  const SizedBox.shrink(),
                                Flexible(
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        if (secondaryLabel != null) ...[
                                          FittedBox(
                                            fit: BoxFit.scaleDown,
                                            alignment: Alignment.centerRight,
                                            child: AppActionButton(
                                              label: secondaryLabel!,
                                              onTap: onSecondary,
                                              outlined: true,
                                              shrinkWrap: true,
                                              bold: true,
                                              size: effectiveSecondary,
                                              borderRadius: AppRadii.pill,
                                            ),
                                          ),
                                          SizedBox(height: actionGap),
                                        ],
                                        FittedBox(
                                          fit: BoxFit.scaleDown,
                                          alignment: Alignment.centerRight,
                                          child: AppActionButton(
                                            label: primaryLabel,
                                            icon: primaryIcon,
                                            onTap: primaryLoading
                                                ? null
                                                : onPrimary,
                                            color: primaryLoading ||
                                                    onPrimary == null
                                                ? null
                                                : AppColors.accentOf(context),
                                            foregroundColor: primaryLoading ||
                                                    onPrimary == null
                                                ? null
                                                : AppColors.onAccentOf(
                                                    context,
                                                  ),
                                            shrinkWrap: true,
                                            bold: true,
                                            size: effectivePrimary,
                                            borderRadius: AppRadii.pill,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class AuthFlowError extends StatelessWidget {
  const AuthFlowError(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Text(
      message,
      textAlign: TextAlign.start,
      style: const TextStyle(
        color: AppColors.error,
        fontWeight: FontWeight.w600,
        height: 1.3,
      ),
    );
  }
}
