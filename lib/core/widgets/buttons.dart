import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Tombol utama (design.md §5.1): `primary`, tinggi 48, radius 12, lebar
/// penuh di form; ditekan → `primaryHover`; memuat → spinner putih 20 px.
class PrimaryButton extends StatelessWidget {
  const new({
    required this.label,
    required this.onPressed,
    this.icon,
    this.trailingIcon,
    this.loading = false,
    this.expanded = true,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final bool loading;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final button = FilledButton(
      onPressed: loading ? null : onPressed,
      child: _ButtonContent(
        label: label,
        icon: icon,
        trailingIcon: trailingIcon,
        loading: loading,
        spinnerColor: AppColors.white,
      ),
    );
    return expanded ? SizedBox(width: double.infinity, child: button) : button;
  }
}

/// Tombol sekunder: garis `outlineStrong`, teks `ink`.
class SecondaryButton extends StatelessWidget {
  const new({
    required this.label,
    required this.onPressed,
    this.icon,
    this.loading = false,
    this.expanded = true,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool loading;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final button = OutlinedButton(
      onPressed: loading ? null : onPressed,
      child: _ButtonContent(label: label, icon: icon, loading: loading, spinnerColor: AppColors.primary),
    );
    return expanded ? SizedBox(width: double.infinity, child: button) : button;
  }
}

/// Tombol bahaya (mis. Keluar): teks `dangerInk`, ditekan → latar `dangerSoft`.
class DangerButton extends StatelessWidget {
  const new({
    required this.label,
    required this.onPressed,
    this.icon,
    this.loading = false,
    this.expanded = true,
    this.outlined = true,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool loading;
  final bool expanded;

  /// `true` → bergaris `outline`; `false` → tombol teks saja.
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final style = ButtonStyle(
      foregroundColor: const WidgetStatePropertyAll(AppColors.dangerInk),
      overlayColor: const WidgetStatePropertyAll(AppColors.dangerSoft),
      backgroundColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.pressed) ? AppColors.dangerSoft : (outlined ? AppColors.card : null),
      ),
      side: WidgetStatePropertyAll(
        outlined ? BorderSide(color: AppColors.danger.withValues(alpha: .3)) : BorderSide.none,
      ),
      minimumSize: const WidgetStatePropertyAll(Size(64, AppSpacing.controlHeight)),
      textStyle: const WidgetStatePropertyAll(AppTypography.titleMd),
    );
    final button = OutlinedButton(
      style: style,
      onPressed: loading ? null : onPressed,
      child: _ButtonContent(label: label, icon: icon, loading: loading, spinnerColor: AppColors.dangerInk),
    );
    return expanded ? SizedBox(width: double.infinity, child: button) : button;
  }
}

class _ButtonContent extends StatelessWidget {
  const new({
    required this.label,
    required this.loading,
    required this.spinnerColor,
    this.icon,
    this.trailingIcon,
  });

  final String label;
  final IconData? icon;
  final IconData? trailingIcon;
  final bool loading;
  final Color spinnerColor;

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return SizedBox.square(
        dimension: 20,
        child: CircularProgressIndicator(strokeWidth: 2.5, color: spinnerColor),
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[Icon(icon, size: 20), AppSpacing.gapSm],
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
        if (trailingIcon != null) ...[AppSpacing.gapSm, Icon(trailingIcon, size: 20)],
      ],
    );
  }
}
