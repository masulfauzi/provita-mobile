import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Sapaan: avatar, nama, kelas, nomor nasabah, lonceng notifikasi.
class HomeHeader extends StatelessWidget {
  const HomeHeader({required this.nasabah, required this.unread, required this.onNotifications, super.key});

  final Nasabah nasabah;
  final int unread;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    final sapaan = nasabah.peran == Peran.guru ? 'Selamat datang,' : 'Halo,';
    return Padding(
      padding: AppSpacing.screen,
      child: Row(
        children: [
          Stack(
            children: [
              InitialAvatar(initials: inisial(nasabah.nama), size: 48),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: AppColors.emerald,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
          AppSpacing.gapGutter,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$sapaan ${nasabah.nama} 👋',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.titleSm.copyWith(fontSize: 17, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    if (nasabah.kelas != null) ...[
                      Flexible(
                        child: StatusBadge(label: nasabah.kelas!, tone: BadgeTone.brand),
                      ),
                      AppSpacing.gapSm,
                    ],
                    Text(nasabah.nomorNasabah, style: AppTypography.labelSm),
                  ],
                ),
              ],
            ),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton.filledTonal(
                key: const ValueKey('home-notifications'),
                tooltip: 'Notifikasi',
                style: IconButton.styleFrom(backgroundColor: AppColors.white),
                onPressed: onNotifications,
                icon: const Icon(Symbols.notifications, color: AppColors.slate900),
              ),
              if (unread > 0)
                Positioned(
                  right: 4,
                  top: 2,
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 18),
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                    decoration: BoxDecoration(
                      color: AppColors.danger,
                      borderRadius: AppRadius.brFull,
                      border: Border.all(color: AppColors.white, width: 1.5),
                    ),
                    child: Text(
                      '$unread',
                      textAlign: TextAlign.center,
                      style: AppTypography.labelSm.copyWith(color: AppColors.white, fontSize: 10),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
