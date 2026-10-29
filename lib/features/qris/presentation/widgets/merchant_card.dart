import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/qris/domain/entities/merchant_info.dart';
import 'package:bank_provita/features/qris/domain/entities/qris_payload.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

class MerchantCard extends StatelessWidget {
  const MerchantCard({required this.merchant, required this.payload, super.key});
  final MerchantInfo merchant;
  final QrisPayload payload;

  @override
  Widget build(BuildContext context) => ProvitaCard(
    child: Row(
      children: [
        const TintedIcon(icon: Symbols.storefront, size: 52, iconSize: 26, shape: BoxShape.rectangle),
        AppSpacing.gapGutter,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(merchant.nama, style: AppTypography.titleSm, overflow: TextOverflow.ellipsis),
                  ),
                  if (merchant.resmi) ...[
                    AppSpacing.gapXs,
                    const StatusBadge(label: 'Resmi', icon: Symbols.verified),
                  ],
                ],
              ),
              Text('SMK Negeri 2 Semarang • ${merchant.lokasi}', style: AppTypography.bodySm),
              const SizedBox(height: 2),
              Row(
                children: [
                  const Icon(Symbols.qr_code_2, size: 14, color: AppColors.slate400),
                  const SizedBox(width: 2),
                  Text(
                    'NMID: ${merchant.nmid}',
                    style: AppTypography.labelSm.copyWith(color: AppColors.slate400),
                  ),
                  AppSpacing.gapSm,
                  StatusBadge(
                    label: payload.isDynamic ? 'QRIS Dinamis' : 'QRIS Statis Aktif',
                    tone: BadgeTone.info,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
