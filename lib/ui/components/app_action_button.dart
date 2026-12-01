import 'package:atlas_mobile_pi1/core/theme/app_colors.dart';
import 'package:atlas_mobile_pi1/core/theme/app_radii.dart';
import 'package:atlas_mobile_pi1/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

enum AppActionButtonSize { xs, sm, md, lg, xl }

class AppActionButtonMetrics {
  const AppActionButtonMetrics({
    required this.height,
    required this.fontSize,
    required this.padH,
    required this.iconSize,
    required this.iconGap,
    required this.iconPadL,
    required this.iconPadR,
  });

  final double height;
  final double fontSize;
  final double padH;
  final double iconSize;
  final double iconGap;
  final double iconPadL;
  final double iconPadR;

  static const xs = AppActionButtonMetrics(
    height: 32,
    fontSize: 14,
    padH: 16,
    iconSize: 16,
    iconGap: 4,
    iconPadL: 12,
    iconPadR: 16,
  );

  static const sm = AppActionButtonMetrics(
    height: 44,
    fontSize: 15,
    padH: 24,
    iconSize: 20,
    iconGap: 8,
    iconPadL: 20,
    iconPadR: 24,
  );

  static const md = AppActionButtonMetrics(
    height: 52,
    fontSize: 16,
    padH: 32,
    iconSize: 24,
    iconGap: 8,
    iconPadL: 24,
    iconPadR: 32,
  );

  static const lg = AppActionButtonMetrics(
    height: 60,
    fontSize: 17,
    padH: 40,
    iconSize: 28,
    iconGap: 8,
    iconPadL: 28,
    iconPadR: 40,
  );

  static const xl = AppActionButtonMetrics(
    height: 68,
    fontSize: 18,
    padH: 48,
    iconSize: 32,
    iconGap: 8,
    iconPadL: 32,
    iconPadR: 48,
  );

  static AppActionButtonMetrics of(AppActionButtonSize size) => switch (size) {
    AppActionButtonSize.xs => xs,
    AppActionButtonSize.sm => sm,
    AppActionButtonSize.md => md,
    AppActionButtonSize.lg => lg,
    AppActionButtonSize.xl => xl,
  };
}

class AppActionButton extends StatelessWidget {
  const AppActionButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.color,
    this.foregroundColor,
    this.height = AppSpacing.buttonHeight,
    this.borderRadius = AppRadii.button,
    this.bold = false,
    this.stacked = false,
    this.emphasized = false,
    this.alignStart = false,
    this.outlined = false,
    this.shrinkWrap = false,
    this.size,
  });

  /// CTA de sheet (altura maior, radius alinhado à sheet).
  const AppActionButton.sheet({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.color,
    this.foregroundColor,
    this.bold = true,
    this.stacked = false,
    this.emphasized = true,
    this.alignStart = false,
  }) : height = AppSpacing.buttonHeightLg,
       borderRadius = AppRadii.sheetButton,
       outlined = false,
       shrinkWrap = false,
       size = null;

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final Color? color;
  final Color? foregroundColor;
  final double height;
  final BorderRadius borderRadius;
  final bool bold;
  final bool stacked;

  /// Fundo invertido para CTA em destaque.
  final bool emphasized;

  /// Ícone + texto alinhados à esquerda (com padding).
  final bool alignStart;

  /// Fundo transparente e borda. Não altera o botão preenchido padrão.
  final bool outlined;

  /// Largura do conteúdo, em vez de esticar na linha.
  final bool shrinkWrap;

  /// Escala xs–xl. Sem valor, o botão usa a métrica atual.
  final AppActionButtonSize? size;

  @override
  Widget build(BuildContext context) {
    final isDisabled = onTap == null;
    final Color bg;
    final Color fg;
    final metrics = size == null ? null : AppActionButtonMetrics.of(size!);

    if (isDisabled) {
      bg = outlined
          ? Colors.transparent
          : (color ?? AppColors.disabledBackground(context));
      fg = foregroundColor ?? AppColors.disabledForeground(context);
    } else if (outlined) {
      bg = Colors.transparent;
      fg = foregroundColor ?? AppColors.textPrimary(context);
    } else if (emphasized) {
      bg = AppColors.textPrimary(context);
      fg = AppColors.surface(context);
    } else if (color != null) {
      bg = color!;
      fg = foregroundColor ?? AppColors.onAccentOf(context);
    } else {
      bg = AppColors.component(context);
      fg = foregroundColor ?? AppColors.textPrimary(context);
    }

    final labelStyle = TextStyle(
      color: fg,
      fontWeight: bold || emphasized ? FontWeight.w600 : FontWeight.w500,
      fontSize: metrics?.fontSize ?? 16,
      letterSpacing: -0.2,
    );
    final iconSize = metrics?.iconSize ?? AppSpacing.iconMd;
    final iconGap = metrics?.iconGap ?? AppSpacing.sm;
    final hasIcon = icon != null;

    final borderSide = outlined
        ? BorderSide(
            color: isDisabled
                ? AppColors.disabledForeground(context)
                : AppColors.border(context),
          )
        : BorderSide.none;

    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius,
        side: borderSide,
      ),
      child: InkWell(
        borderRadius: borderRadius,
        onTap: onTap,
        child: SizedBox(
          height: metrics?.height ?? height,
          child: stacked
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (hasIcon) Icon(icon, color: fg, size: iconSize),
                    if (hasIcon) const SizedBox(height: AppSpacing.xs),
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      style: labelStyle,
                    ),
                  ],
                )
              : Padding(
                  padding: metrics == null
                      ? EdgeInsets.symmetric(
                          horizontal: alignStart
                              ? AppSpacing.lg
                              : (shrinkWrap ? 22 : 0),
                        )
                      : EdgeInsets.only(
                          left: hasIcon ? metrics.iconPadL : metrics.padH,
                          right: hasIcon ? metrics.iconPadR : metrics.padH,
                        ),
                  child: Row(
                    mainAxisSize: shrinkWrap
                        ? MainAxisSize.min
                        : MainAxisSize.max,
                    mainAxisAlignment: alignStart
                        ? MainAxisAlignment.start
                        : MainAxisAlignment.center,
                    children: [
                      if (hasIcon) ...[
                        Icon(icon, color: fg, size: iconSize),
                        SizedBox(width: iconGap),
                      ],
                      if (shrinkWrap)
                        Text(label, style: labelStyle)
                      else
                        Flexible(
                          child: Text(
                            label,
                            style: labelStyle,
                            textAlign: alignStart
                                ? TextAlign.start
                                : TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
