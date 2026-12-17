import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:share_plus/share_plus.dart';

/// Bottom sheet rincian satu mutasi.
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
      'Rincian Mutasi Bank Provita – SMKN 2 Semarang',
      'Nominal: ${rupiahSenSigned(t.nominalSen, incoming: t.masuk)}',
      'Kategori: ${t.kategori.label}',
      if (t.keterangan.isNotEmpty) 'Keterangan: ${t.keterangan}',
      'No. Referensi: ${t.referensi}',
      'Waktu: ${waktuLengkap(t.waktu)}',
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
            TintedIcon(
              icon: TransactionVisual.icon(t),
              background: TransactionVisual.colors(t).$1,
              foreground: TransactionVisual.colors(t).$2,
              size: 40,
              iconSize: 22,
            ),
            AppSpacing.gapGutter,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Rincian Mutasi', style: AppTypography.titleMd),
                  Text(t.masuk ? 'Uang masuk' : 'Uang keluar', style: AppTypography.bodySm),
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
          decoration: const BoxDecoration(color: AppColors.canvas, borderRadius: AppRadius.brLg),
          child: Column(
            children: [
              const Text('Nominal Transaksi', style: AppTypography.bodySm),
              Text(
                rupiahSenSigned(t.nominalSen, incoming: t.masuk),
                style: AppTypography.balance.copyWith(
                  color: t.masuk ? AppColors.successInk : AppColors.dangerInk,
                  fontSize: 28,
                ),
              ),
            ],
          ),
        ),
        AppSpacing.gapMd,
        _Row(label: 'Kategori', value: t.kategori.label),
        _Row(
          label: 'No. Referensi',
          value: t.referensi,
          trailing: IconButton(
            tooltip: 'Salin',
            visualDensity: VisualDensity.compact,
            icon: const Icon(Symbols.content_copy, size: 18, color: AppColors.primary),
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: t.referensi));
              messenger.showSnackBar(const SnackBar(content: Text('No. referensi disalin')));
            },
          ),
        ),
        _Row(label: 'Waktu Transaksi', value: waktuLengkap(t.waktu)),
        if (t.keterangan.isNotEmpty) _Row(label: 'Keterangan', value: t.keterangan),
        _Row(
          label: 'Rekening',
          value: rekening == null ? '-' : '${rekening!.nama} ${samarkanRekening(rekening!.nomor)}',
        ),
        if (t.saldoSetelahSen != null)
          _Row(label: 'Saldo setelah transaksi', value: rupiahSen(t.saldoSetelahSen!)),
        if (t.petugas != null) _Row(label: 'Petugas', value: t.petugas!),
        AppSpacing.gapMd,
        const MessageBanner(
          message: 'Ada yang tidak sesuai?',
          detail: 'Sebutkan nomor referensi ini ke teller Bank Mini.',
        ),
        AppSpacing.gapLg,
        PrimaryButton(
          label: 'Bagikan Rincian',
          icon: Symbols.share,
          onPressed: () =>
              SharePlus.instance.share(ShareParams(text: _shareText(), subject: 'Rincian Mutasi')),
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
