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

/// Bottom nav (design.md §5.8): latar `card`, garis atas `outline`, tab aktif
/// berupa kapsul 56×32 `primarySoftStrong` dengan ikon & label `primary`.
///
/// Dengan [onQrisTap], tombol QRIS 56×56 melayang −18 px di tengah [items].
class ProvitaBottomNav extends StatelessWidget {
  const new({
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.onQrisTap,
    super.key,
  });

  final List<ProvitaNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  /// `null` → tanpa tombol QRIS.
  final VoidCallback? onQrisTap;

  static const barHeight = 68.0;
  static const _menonjol = 18.0;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final qris = onQrisTap != null;
    final tengah = (items.length / 2).ceil();
    final bar = DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.outline)),
      ),
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: Row(
          children: [
            for (var i = 0; i < items.length; i++) ...[
              if (qris && i == tengah) const Expanded(child: _QrisLabel()),
              _tab(i),
            ],
          ],
        ),
      ),
    );
    if (!qris) return SizedBox(height: barHeight + bottomInset, child: bar);
    return SizedBox(
      height: barHeight + bottomInset + _menonjol,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          Positioned.fill(top: _menonjol, child: bar),
          Positioned(top: 0, child: _QrisButton(onTap: onQrisTap!)),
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

class _QrisLabel extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.bottomCenter,
    child: Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text('QRIS', style: AppTypography.labelMd.copyWith(color: AppColors.primary)),
    ),
  );
}

class _QrisButton extends StatelessWidget {
  const new({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: 'Scan QRIS',
    child: GestureDetector(
      onTap: onTap,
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
  );
}
