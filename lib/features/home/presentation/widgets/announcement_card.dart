import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/home/domain/entities/pengumuman.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

class AnnouncementCard extends StatelessWidget {
  const AnnouncementCard({required this.pengumuman, super.key});
  final Pengumuman pengumuman;

  @override
  Widget build(BuildContext context) {
    final p = pengumuman;
    final bold = p.tebal;
    final parts = bold != null && p.isi.contains(bold) ? p.isi.split(bold) : [p.isi];
    return ProvitaCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TintedIcon(
            icon: Symbols.campaign,
            background: AppColors.warningSoft,
            foreground: AppColors.warningInk,
            shape: BoxShape.rectangle,
            size: 40,
            iconSize: 22,
          ),
          AppSpacing.gapGutter,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      p.judul.toUpperCase(),
                      style: AppTypography.labelSm.copyWith(color: AppColors.warningInk, letterSpacing: 0.5),
                    ),
                    AppSpacing.gapXs,
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(color: AppColors.warning, shape: BoxShape.circle),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text.rich(
                  TextSpan(
                    style: AppTypography.bodyMd.copyWith(color: AppColors.ink),
                    children: [
                      TextSpan(text: parts.first),
                      if (parts.length > 1) ...[
                        TextSpan(
                          text: bold,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        TextSpan(text: parts.sublist(1).join(bold!)),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
