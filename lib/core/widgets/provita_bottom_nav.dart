import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

class ProvitaNavItem {
  const new({required this.icon, required this.label, this.showDot = false});
  final IconData icon;
  final String label;

  /// Titik merah (mis. notifikasi belum dibaca).
  final bool showDot;
}

/// Bottom nav 5 slot dengan tombol QRIS tengah 56×56 melayang −18 px.
/// Gaya (design.md §5.8): latar `card`, garis atas `outline`, tab aktif
/// berupa kapsul 56×32 `primarySoftStrong` dengan ikon & label `primary`.
/// [items] berisi 4 tab (2 kiri, 2 kanan); [currentIndex] 0–3.
class ProvitaBottomNav extends StatelessWidget {
  const new({
    required this.items,
    required this.currentIndex,
    required this.onTap,
    required this.onQrisTap,
    super.key,
  }) : assert(items.length == 4, 'ProvitaBottomNav butuh 4 tab + QRIS');

  final List<ProvitaNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onQrisTap;

  static const barHeight = 68.0;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return SizedBox(
      height: barHeight + bottomInset + 18,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          Positioned.fill(
            top: 18,
            child: DecoratedBox(
              decoration: const BoxDecoration(
                color: AppColors.card,
                border: Border(top: BorderSide(color: AppColors.outline)),
              ),
              child: Padding(
                padding: EdgeInsets.only(bottom: bottomInset),
                child: Row(
                  children: [
                    for (var i = 0; i < 2; i++) _tab(i),
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(
                            'QRIS',
                            style: AppTypography.labelMd.copyWith(color: AppColors.primary),
                          ),
                        ),
                      ),
                    ),
                    for (var i = 2; i < 4; i++) _tab(i),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            child: Semantics(
              button: true,
              label: 'Scan QRIS',
              child: GestureDetector(
                onTap: onQrisTap,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.card, width: 3),
                    boxShadow: AppShadows.raised,
                  ),
                  child: const Icon(Symbols.qr_code_scanner, color: AppColors.white, size: 28),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tab(int i) {
    final item = items[i];
    final active = i == currentIndex;
    final color = active ? AppColors.primary : AppColors.muted;
    return Expanded(
      child: InkResponse(
        onTap: () => onTap(i),
        child: Semantics(
          selected: active,
          label: item.label,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 56,
                height: 32,
                decoration: BoxDecoration(
                  color: active ? AppColors.primarySoftStrong : AppColors.transparent,
                  borderRadius: AppRadius.brFull,
                ),
                alignment: Alignment.center,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(item.icon, color: color, size: 22, fill: active ? 1 : 0),
                    if (item.showDot)
                      Positioned(
                        right: -2,
                        top: -1,
                        child: Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color: AppColors.danger,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.card, width: 1.5),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.labelMd.copyWith(color: color, letterSpacing: 0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
