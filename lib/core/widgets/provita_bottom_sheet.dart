import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Membuka bottom sheet bergaya Provita: handle 36×4, radius atas 24,
/// scrim ink 45 % (design.md §5.9).
Future<T?> showProvitaBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  String? title,
  bool showClose = true,
  bool isScrollControlled = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: isScrollControlled,
    backgroundColor: AppColors.card,
    barrierColor: AppColors.scrim,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheetTop),
    builder: (context) => ProvitaBottomSheet(title: title, showClose: showClose, child: builder(context)),
  );
}

class ProvitaBottomSheet extends StatelessWidget {
  const new({required this.child, this.title, this.showClose = true, super.key});

  final Widget child;
  final String? title;
  final bool showClose;

  @override
  Widget build(BuildContext context) {
    // Latar & bayangan level 3 disediakan Material milik modal bottom sheet,
    // sehingga efek ink ListTile di dalamnya tetap terlihat.
    return Material(
      color: AppColors.card,
      borderRadius: AppRadius.sheetTop,
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: AppSpacing.sm),
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: const BoxDecoration(
                  color: AppColors.outlineStrong,
                  borderRadius: AppRadius.brFull,
                ),
              ),
            ),
            if (title != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.xs, 0),
                child: Row(
                  children: [
                    Expanded(child: Text(title!, style: AppTypography.headlineSm)),
                    if (showClose)
                      IconButton(
                        tooltip: 'Tutup',
                        onPressed: () => Navigator.of(context).maybePop(),
                        icon: const Icon(Symbols.close, color: AppColors.muted),
                      ),
                  ],
                ),
              ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.lg,
                ),
                child: SafeArea(top: false, child: child),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
