import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class QuickActionItem {
  const new({
    required this.icon,
    required this.label,
    required this.onTap,
    this.sublabel,
    this.background = AppColors.primarySoftStrong,
    this.foreground = AppColors.primary,
    this.badge,
    this.comingSoon = false,
  });

  final IconData icon;
  final String label;
  final String? sublabel;
  final VoidCallback onTap;
  final Color background;
  final Color foreground;

  /// Tag kecil di atas ikon, mis. "Kantin".
  final String? badge;

  /// Menampilkan badge "Segera" dan ikon diredupkan.
  final bool comingSoon;
}

/// Grid aksi cepat: ikon bulat 48×48 berlatar tint.
class QuickActionGrid extends StatelessWidget {
  const new({required this.items, this.columns = 4, super.key});
  final List<QuickActionItem> items;
  final int columns;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisExtent: 104,
        crossAxisSpacing: AppSpacing.xs,
        mainAxisSpacing: AppSpacing.sm,
      ),
      itemCount: items.length,
      itemBuilder: (context, i) => _QuickActionTile(item: items[i]),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const new({required this.item});
  final QuickActionItem item;

  @override
  Widget build(BuildContext context) {
    final tag = item.comingSoon ? 'Segera' : item.badge;
    return InkWell(
      onTap: item.onTap,
      borderRadius: AppRadius.brMd,
      child: Padding(
        padding: const EdgeInsets.only(top: AppSpacing.sm),
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: item.comingSoon ? AppColors.hairline : item.background,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(item.icon, color: item.comingSoon ? AppColors.subtle : item.foreground),
                ),
                if (tag != null)
                  Positioned(
                    top: -10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                      decoration: BoxDecoration(
                        color: item.comingSoon ? AppColors.warningSoft : AppColors.primary,
                        borderRadius: AppRadius.brFull,
                        border: Border.all(color: AppColors.card, width: 1.5),
                      ),
                      child: Text(
                        tag,
                        style: AppTypography.labelSm.copyWith(
                          color: item.comingSoon ? AppColors.warningInk : AppColors.white,
                          fontSize: 9,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            AppSpacing.gapSm,
            Text(
              item.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.labelMd.copyWith(fontSize: 12),
              textAlign: TextAlign.center,
            ),
            if (item.sublabel != null)
              Text(
                item.sublabel!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bodySm.copyWith(fontSize: 11),
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ),
    );
  }
}
