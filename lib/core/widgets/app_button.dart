import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

enum AppButtonVariant { primary, secondary, ghost, danger }
enum AppButtonSize { small, medium, large }

/// Unified button used everywhere in the app — CTAs, form actions,
/// card actions. Keeps radius, padding and states consistent.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.medium,
    this.icon,
    this.loading = false,
    this.fullWidth = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final IconData? icon;
  final bool loading;
  final bool fullWidth;

  double get _verticalPadding {
    switch (size) {
      case AppButtonSize.small:
        return AppSpacing.sm;
      case AppButtonSize.medium:
        return AppSpacing.md + 2;
      case AppButtonSize.large:
        return AppSpacing.lg;
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color fg;
    final Border? border;

    switch (variant) {
      case AppButtonVariant.primary:
        bg = AppColors.accent;
        fg = Colors.white;
        border = null;
        break;
      case AppButtonVariant.secondary:
        bg = AppColors.card;
        fg = AppColors.textPrimary;
        border = Border.all(color: AppColors.border);
        break;
      case AppButtonVariant.ghost:
        bg = Colors.transparent;
        fg = AppColors.accentSoft;
        border = null;
        break;
      case AppButtonVariant.danger:
        bg = AppColors.error.withOpacity(0.12);
        fg = AppColors.error;
        border = Border.all(color: AppColors.error.withOpacity(0.3));
        break;
    }

    final child = loading
        ? SizedBox(
            height: 18,
            width: 18,
            child: CircularProgressIndicator(strokeWidth: 2, color: fg),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18, color: fg),
                const SizedBox(width: AppSpacing.sm),
              ],
              Text(label, style: AppTypography.button.copyWith(color: fg)),
            ],
          );

    return SizedBox(
      width: fullWidth ? double.infinity : null,
      child: Material(
        color: bg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: border?.top ?? BorderSide.none,
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.md),
          onTap: onPressed == null || loading ? null : onPressed,
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: _verticalPadding,
              horizontal: AppSpacing.xl,
            ),
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}

/// Small circular icon-only button, used in app bars and card actions.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.selected = false,
    this.color,
    this.size = 20,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final bool selected;
  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final resolved = color ?? (selected ? AppColors.accent : AppColors.textSecondary);
    return Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Icon(icon, size: size, color: resolved),
        ),
      ),
    );
  }
}
