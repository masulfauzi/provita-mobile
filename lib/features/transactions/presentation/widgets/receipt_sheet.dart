import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:share_plus/share_plus.dart';

/// Bottom sheet "Bukti Mutasi Transaksi".
Future<void> showReceiptSheet(BuildContext context, Transaksi t, {Rekening? rekening}) =>
    showProvitaBottomSheet<void>(
      context: context,
      builder: (context) => ReceiptSheet(transaksi: t, rekening: rekening),
    );

class ReceiptSheet extends StatelessWidget {
  const ReceiptSheet({required this.transaksi, this.rekening, super.key});
  final Transaksi transaksi;
  final Rekening? rekening;

  String _shareText() {
    final t = transaksi;
    return [
      'Bukti Mutasi Bank Provita – SMKN 2 Semarang',
      'Nominal: ${rupiahSigned(t.nominal, incoming: t.masuk)}',
      '${t.masuk ? 'Pengirim' : 'Penerima'}: ${t.pihak ?? t.judul}',
      'No. Referensi: ${t.referensi}',
      'Waktu: ${waktuLengkap(t.waktu)}',
      'Status: ${t.status.label}',
    ].join('\n');
  }

  @override
  Widget build(BuildContext context) {
    final t = transaksi;
    final messenger = ScaffoldMessenger.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const TintedIcon(
              icon: Symbols.check,
              background: AppColors.emeraldTint,
              foreground: AppColors.darkEmerald,
              size: 40,
              iconSize: 22,
            ),
            AppSpacing.gapGutter,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Bukti Mutasi Transaksi', style: AppTypography.titleSm),
                  Text('Transaksi ${t.status.label} & Terverifikasi', style: AppTypography.bodySm),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Tutup',
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Symbols.close),
            ),
          ],
        ),
        AppSpacing.gapMd,
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: const BoxDecoration(color: AppColors.slate50, borderRadius: AppRadius.brLg),
          child: Column(
            children: [
              const Text('Nominal Transaksi', style: AppTypography.bodySm),
              Text(
                rupiahSigned(t.nominal, incoming: t.masuk),
                style: AppTypography.displayBalance.copyWith(
                  color: t.masuk ? AppColors.darkEmerald : AppColors.slate900,
                  fontSize: 28,
                ),
              ),
              AppSpacing.gapXs,
              const Text('Bank Mini SMKN 2 Semarang', style: AppTypography.labelSm),
            ],
          ),
        ),
        AppSpacing.gapMd,
        _Row(label: t.masuk ? 'Pengirim' : 'Merchant / Penerima', value: t.pihak ?? t.judul),
        _Row(
          label: 'No. Referensi',
          value: t.referensi,
          trailing: IconButton(
            tooltip: 'Salin',
            visualDensity: VisualDensity.compact,
            icon: const Icon(Symbols.content_copy, size: 18, color: AppColors.deepTeal),
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: t.referensi));
              messenger.showSnackBar(const SnackBar(content: Text('Teks berhasil disalin')));
            },
          ),
        ),
        _Row(label: 'Waktu Transaksi', value: waktuLengkap(t.waktu)),
        _Row(label: 'Metode Transaksi', value: t.metode.isEmpty ? t.kategori.label : t.metode),
        _Row(label: 'Sumber Dana', value: rekening?.nama ?? '-'),
        _Row(label: 'Biaya Administrasi', value: t.biaya == 0 ? 'Gratis' : rupiah(t.biaya)),
        if ((t.catatan ?? t.keterangan).isNotEmpty) ...[
          AppSpacing.gapSm,
          Container(
            padding: const EdgeInsets.all(AppSpacing.gutter),
            decoration: const BoxDecoration(color: AppColors.amberTint, borderRadius: AppRadius.brMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Catatan / Keterangan:',
                  style: AppTypography.labelSm.copyWith(color: AppColors.tertiary),
                ),
                Text(
                  t.catatan ?? t.keterangan,
                  style: AppTypography.bodyMd.copyWith(color: AppColors.slate900),
                ),
              ],
            ),
          ),
        ],
        AppSpacing.gapLg,
        PrimaryButton(
          label: 'Bagikan Bukti Transaksi',
          icon: Symbols.share,
          onPressed: () => SharePlus.instance.share(ShareParams(text: _shareText(), subject: 'Bukti Mutasi')),
        ),
        AppSpacing.gapSm,
        SecondaryButton(
          label: 'Laporkan Masalah',
          icon: Symbols.flag,
          onPressed: () {
            Navigator.of(context).pop();
            messenger.showSnackBar(
              SnackBar(content: Text('Laporan ${t.referensi} dikirim ke petugas Bank Mini.')),
            );
          },
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value, this.trailing});
  final String label;
  final String value;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      children: [
        Expanded(flex: 4, child: Text(label, style: AppTypography.bodySm)),
        Expanded(
          flex: 6,
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: AppTypography.labelMd.copyWith(fontFeatures: AppTypography.numericFeatures),
          ),
        ),
        ?trailing,
      ],
    ),
  );
}
