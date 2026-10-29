import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/notifications/domain/entities/notifikasi.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Kartu notifikasi yang bisa digeser: kanan → tandai dibaca, kiri → hapus.
class NotificationCard extends StatelessWidget {
  const NotificationCard({
    required this.notifikasi,
    required this.onTap,
    required this.onToggleRead,
    required this.onDelete,
    super.key,
  });

  final Notifikasi notifikasi;
  final VoidCallback onTap;
  final VoidCallback onToggleRead;
  final VoidCallback onDelete;

  (IconData, Color, Color) get _visual => switch (notifikasi.jenis) {
    JenisNotifikasi.setoran => (Symbols.savings, AppColors.emeraldTint, AppColors.darkEmerald),
    JenisNotifikasi.qris => (Symbols.qr_code_scanner, AppColors.lightTeal, AppColors.deepTeal),
    JenisNotifikasi.transferMasuk => (Symbols.call_received, AppColors.emeraldTint, AppColors.darkEmerald),
    JenisNotifikasi.spp => (Symbols.school, AppColors.indigoTint, AppColors.indigo),
    JenisNotifikasi.pengumuman => (Symbols.campaign, AppColors.amberTint, AppColors.tertiary),
    JenisNotifikasi.keamanan => (Symbols.verified_user, AppColors.dangerTint, AppColors.danger),
    JenisNotifikasi.promo => (Symbols.redeem, AppColors.amberTint, AppColors.amber),
  };

  @override
  Widget build(BuildContext context) {
    final n = notifikasi;
    final (icon, bg, fg) = _visual;
    return Dismissible(
      key: ValueKey('notif-${n.id}'),
      background: _SwipeBackground(
        alignment: Alignment.centerLeft,
        color: AppColors.deepTeal,
        icon: n.dibaca ? Symbols.mark_email_unread : Symbols.mark_email_read,
        label: n.dibaca ? 'Belum Dibaca' : 'Dibaca',
      ),
      secondaryBackground: const _SwipeBackground(
        alignment: Alignment.centerRight,
        color: AppColors.danger,
        icon: Symbols.delete,
        label: 'Hapus',
      ),
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          onToggleRead();
          return false;
        }
        return true;
      },
      onDismissed: (_) => onDelete(),
      child: ProvitaCard(
        onTap: onTap,
        color: n.dibaca ? AppColors.white : AppColors.surfaceContainerLow,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TintedIcon(icon: icon, background: bg, foreground: fg, size: 44, iconSize: 22),
            AppSpacing.gapGutter,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          n.label.toUpperCase(),
                          style: AppTypography.labelSm.copyWith(color: fg, letterSpacing: 0.4),
                        ),
                      ),
                      Text(
                        waktuLalu(n.waktu),
                        style: AppTypography.labelSm.copyWith(color: AppColors.slate400),
                      ),
                      if (!n.dibaca) ...[
                        AppSpacing.gapSm,
                        GestureDetector(
                          onTap: onToggleRead,
                          child: Container(
                            width: 10,
                            height: 10,
                            decoration: const BoxDecoration(color: AppColors.emerald, shape: BoxShape.circle),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    n.judul,
                    style: AppTypography.titleSm.copyWith(
                      fontSize: 15,
                      fontWeight: n.dibaca ? FontWeight.w600 : FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(n.isi, style: AppTypography.bodySm.copyWith(height: 1.45)),
                  if (n.aksi != null) ...[
                    AppSpacing.gapSm,
                    Row(
                      children: [
                        Text(n.aksi!, style: AppTypography.labelMd.copyWith(color: AppColors.deepTeal)),
                        const Icon(Symbols.chevron_right, size: 16, color: AppColors.deepTeal),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({
    required this.alignment,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Alignment alignment;
  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    alignment: alignment,
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
    decoration: BoxDecoration(color: color, borderRadius: AppRadius.brLg),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppColors.white),
        Text(label, style: AppTypography.labelSm.copyWith(color: AppColors.white)),
      ],
    ),
  );
}
