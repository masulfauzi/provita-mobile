import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/qris/presentation/providers/qris_providers.dart';
import 'package:bank_provita/features/qris/presentation/widgets/merchant_card.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:share_plus/share_plus.dart';

/// Kartu sumber dana (bisa diketuk untuk memilih rekening lain).
class SourceFundCard extends StatelessWidget {
  const SourceFundCard({required this.rekening, this.onTap, super.key});
  final Rekening? rekening;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => ProvitaCard(
    onTap: onTap,
    padding: const EdgeInsets.all(AppSpacing.gutter),
    color: AppColors.canvas,
    child: Row(
      children: [
        const TintedIcon(icon: Symbols.account_balance_wallet, size: 40, iconSize: 20),
        AppSpacing.gapGutter,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Sumber Dana', style: AppTypography.labelSm),
              Text(rekening?.nama ?? 'Tidak ada rekening yang bisa dipakai', style: AppTypography.labelMd),
              if (rekening != null) Text(samarkanNomor(rekening!.nomor), style: AppTypography.bodySm),
            ],
          ),
        ),
        if (rekening != null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text('Saldo Aktif', style: AppTypography.labelSm),
              Text(rupiah(rekening!.saldo), style: AppTypography.amount.copyWith(fontSize: 14)),
            ],
          ),
        if (onTap != null) const Icon(Symbols.expand_more, color: AppColors.subtle),
      ],
    ),
  );
}

class AmountStep extends StatelessWidget {
  const AmountStep({
    required this.state,
    required this.onDigits,
    required this.onDelete,
    required this.onQuick,
    required this.onNote,
    required this.onPickSource,
    required this.onNext,
    super.key,
  });

  final QrisPayState state;
  final ValueChanged<String> onDigits;
  final VoidCallback onDelete;
  final ValueChanged<int> onQuick;
  final VoidCallback onNote;
  final VoidCallback? onPickSource;
  final VoidCallback onNext;

  static const quick = [5000, 10000, 15000, 20000];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MerchantCard(merchant: state.merchant, payload: state.payload),
        AppSpacing.gapGutter,
        SourceFundCard(rekening: state.source, onTap: onPickSource),
        AppSpacing.gapLg,
        const Text('Nominal Pembayaran', style: AppTypography.labelMd, textAlign: TextAlign.center),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text('Rp ', style: AppTypography.headlineSm.copyWith(color: AppColors.muted)),
            Text(
              angka(state.amount),
              key: const ValueKey('qris-amount'),
              style: AppTypography.balance.copyWith(fontSize: 40, height: 1.2),
            ),
          ],
        ),
        if (state.failure != null)
          Text(
            state.failure!.message,
            textAlign: TextAlign.center,
            style: AppTypography.labelSm.copyWith(color: AppColors.dangerInk),
          ),
        AppSpacing.gapGutter,
        Wrap(
          alignment: WrapAlignment.center,
          spacing: AppSpacing.sm,
          children: [
            for (final q in quick)
              ChoiceChip(
                label: Text(rupiah(q)),
                selected: state.amount == q,
                onSelected: (_) => onQuick(q),
                labelStyle: AppTypography.labelMd.copyWith(
                  color: state.amount == q ? AppColors.primaryHover : AppColors.ink,
                ),
              ),
          ],
        ),
        TextButton.icon(
          onPressed: onNote,
          icon: const Icon(Symbols.edit_note),
          label: Text(
            state.note.isEmpty ? 'Tambah catatan' : 'Catatan: ${state.note}',
            overflow: TextOverflow.ellipsis,
          ),
        ),
        NumericKeypad(showLetters: false, extraKey: '00', onDigit: onDigits, onBackspace: onDelete),
        AppSpacing.gapMd,
        PrimaryButton(
          key: const ValueKey('qris-next'),
          label: 'Lanjut ke Konfirmasi',
          trailingIcon: Symbols.arrow_forward,
          onPressed: state.amount > 0 && state.source != null ? onNext : null,
        ),
      ],
    );
  }
}

class ReviewStep extends StatelessWidget {
  const ReviewStep({
    required this.state,
    required this.onConfirm,
    required this.onChangeAmount,
    required this.onPickSource,
    super.key,
  });

  final QrisPayState state;
  final VoidCallback onConfirm;
  final VoidCallback? onChangeAmount;
  final VoidCallback? onPickSource;

  @override
  Widget build(BuildContext context) {
    final sisa = (state.source?.saldo ?? 0) - state.amount;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MerchantCard(merchant: state.merchant, payload: state.payload),
        AppSpacing.gapMd,
        ProvitaCard(
          child: Column(
            children: [
              _Line(label: 'Waktu Transaksi', value: 'Hari ini, ${jam(DateTime.now())} WIB'),
              const Divider(height: AppSpacing.lg),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('Rincian Pembayaran', style: AppTypography.labelMd),
              ),
              AppSpacing.gapSm,
              _Line(label: 'Nominal Transaksi', value: rupiah(state.amount)),
              const _Line(label: 'Biaya Layanan Bank Provita', value: 'Gratis • Rp 0'),
              const Divider(height: AppSpacing.lg),
              _Line(label: 'Total Pembayaran', value: rupiah(state.amount), strong: true),
            ],
          ),
        ),
        AppSpacing.gapGutter,
        SourceFundCard(rekening: state.source, onTap: onPickSource),
        AppSpacing.gapSm,
        _Line(
          label: 'Sisa Saldo Nanti',
          value: rupiah(sisa < 0 ? 0 : sisa),
          valueColor: sisa < 0 ? AppColors.dangerInk : AppColors.successInk,
        ),
        if (state.note.isNotEmpty) ...[
          AppSpacing.gapSm,
          Container(
            padding: const EdgeInsets.all(AppSpacing.gutter),
            decoration: const BoxDecoration(color: AppColors.warningSoft, borderRadius: AppRadius.brMd),
            child: Row(
              children: [
                const Icon(Symbols.chat_bubble, size: 18, color: AppColors.warningInk),
                AppSpacing.gapSm,
                Expanded(child: Text('Catatan Transaksi: ${state.note}', style: AppTypography.bodySm)),
              ],
            ),
          ),
        ],
        AppSpacing.gapMd,
        const Row(
          children: [
            Icon(Symbols.verified_user, size: 18, color: AppColors.success),
            AppSpacing.gapSm,
            Expanded(
              child: Text(
                'Transaksi dilindungi enkripsi sekolah dan diverifikasi PIN Bank Provita 6 digit.',
                style: AppTypography.bodySm,
              ),
            ),
          ],
        ),
        AppSpacing.gapLg,
        PrimaryButton(
          key: const ValueKey('qris-confirm'),
          label: 'Konfirmasi & Bayar',
          icon: Symbols.lock,
          onPressed: onConfirm,
        ),
        if (onChangeAmount != null) ...[
          AppSpacing.gapSm,
          SecondaryButton(label: 'Ubah Nominal', onPressed: onChangeAmount),
        ],
      ],
    );
  }
}

class PinStep extends StatelessWidget {
  const PinStep({
    required this.state,
    required this.onDigit,
    required this.onDelete,
    required this.onBiometric,
    required this.onForgot,
    super.key,
  });

  final QrisPayState state;
  final ValueChanged<String> onDigit;
  final VoidCallback onDelete;
  final VoidCallback? onBiometric;
  final VoidCallback onForgot;

  @override
  Widget build(BuildContext context) {
    final wrongPin = state.failure?.type == FailureType.wrongPin;
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.gutter),
          decoration: const BoxDecoration(color: AppColors.canvas, borderRadius: AppRadius.brMd),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(state.merchant.nama, style: AppTypography.labelMd),
                    Text(
                      '${state.source?.nama ?? '-'} (${samarkanNomor(state.source?.nomor ?? '')})',
                      style: AppTypography.bodySm,
                    ),
                  ],
                ),
              ),
              Text(rupiah(state.amount), style: AppTypography.amount),
            ],
          ),
        ),
        AppSpacing.gapLg,
        const TintedIcon(icon: Symbols.key, size: 56, iconSize: 28),
        AppSpacing.gapSm,
        const Text('Masukkan PIN Transaksi', style: AppTypography.headlineSm),
        Text(
          'Masukkan 6 digit PIN Bank Provita Anda untuk mengotorisasi pembayaran ke ${state.merchant.nama}.',
          textAlign: TextAlign.center,
          style: AppTypography.bodySm,
        ),
        AppSpacing.gapLg,
        if (state.processing)
          const SizedBox(height: 14, width: 120, child: LinearProgressIndicator(minHeight: 3))
        else
          PinDots(filled: state.pin.length, error: wrongPin, errorTick: state.errorTick),
        AppSpacing.gapSm,
        SizedBox(
          height: 18,
          child: wrongPin
              ? Text(
                  'PIN salah. Coba lagi.',
                  style: AppTypography.labelSm.copyWith(color: AppColors.dangerInk),
                )
              : null,
        ),
        AppSpacing.gapMd,
        NumericKeypad(
          showLetters: false,
          enabled: !state.processing,
          onDigit: onDigit,
          onBackspace: onDelete,
          onBiometric: onBiometric,
        ),
        TextButton(onPressed: onForgot, child: const Text('Lupa PIN Transaksi?')),
      ],
    );
  }
}

class ReceiptStep extends StatelessWidget {
  const ReceiptStep({required this.state, required this.pengirim, required this.onDone, super.key});
  final QrisPayState state;
  final String pengirim;
  final VoidCallback onDone;

  String _shareText() {
    final r = state.receipt!;
    return [
      'Resi Pembayaran QRIS – Bank Provita SMKN 2 Semarang',
      'Penerima: ${r.merchant.nama} (${r.merchant.lokasi})',
      'NMID: ${r.merchant.nmid}',
      'Total: ${rupiah(r.nominal)}',
      'No. Referensi: ${r.referensi}',
      'Waktu: ${waktuLengkap(r.waktu)}',
    ].join('\n');
  }

  @override
  Widget build(BuildContext context) {
    final r = state.receipt!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppSpacing.gapMd,
        const Center(
          child: TintedIcon(
            icon: Symbols.check,
            size: 80,
            iconSize: 44,
            background: AppColors.successSoft,
            foreground: AppColors.successInk,
          ),
        ),
        AppSpacing.gapMd,
        const Center(child: StatusBadge(label: 'Transaksi Berhasil')),
        AppSpacing.gapSm,
        const Text('Pembayaran Sukses!', style: AppTypography.headlineMd, textAlign: TextAlign.center),
        Text(
          'Terima kasih, saldo tabungan Anda berhasil dibayarkan ke ${r.merchant.nama}.',
          style: AppTypography.bodyMd,
          textAlign: TextAlign.center,
        ),
        AppSpacing.gapLg,
        ProvitaCard(
          child: Column(
            children: [
              const Text('Total Pembayaran QRIS', style: AppTypography.bodySm),
              Text(rupiah(r.nominal), style: AppTypography.balance),
              const Divider(height: AppSpacing.lg),
              const Row(
                children: [
                  Expanded(child: Text('Resi Transaksi Resmi', style: AppTypography.labelMd)),
                  Text('SMKN 2 Semarang', style: AppTypography.labelSm),
                ],
              ),
              AppSpacing.gapSm,
              _Line(label: 'No. Referensi', value: r.referensi),
              _Line(label: 'Waktu', value: waktuLengkap(r.waktu)),
              _Line(label: 'Penerima', value: '${r.merchant.nama} (${r.merchant.lokasi})'),
              _Line(label: 'NMID', value: r.merchant.nmid),
              _Line(label: 'Pengirim', value: '$pengirim (${samarkanNomor(r.rekening.nomor)})'),
              const _Line(label: 'Metode', value: 'QRIS Tabungan Siswa'),
              _Line(label: 'Biaya Admin', value: r.biaya == 0 ? 'Rp 0 (Subsidi Sekolah)' : rupiah(r.biaya)),
              if (r.catatan.isNotEmpty) _Line(label: 'Catatan', value: r.catatan),
              if (r.saldoAkhir != null) _Line(label: 'Sisa Saldo', value: rupiah(r.saldoAkhir!)),
              AppSpacing.gapSm,
              const Row(
                children: [
                  Text('Status Jurnal Bank Mini:', style: AppTypography.bodySm),
                  Spacer(),
                  StatusBadge(label: 'Tervalidasi Otomatis', icon: Symbols.done_all),
                ],
              ),
            ],
          ),
        ),
        AppSpacing.gapLg,
        Row(
          children: [
            Expanded(
              child: SecondaryButton(
                label: 'Bagikan Resi',
                icon: Symbols.share,
                onPressed: () =>
                    SharePlus.instance.share(ShareParams(text: _shareText(), subject: 'Resi QRIS')),
              ),
            ),
            AppSpacing.gapSm,
            Expanded(
              child: SecondaryButton(
                label: 'Unduh PDF',
                icon: Symbols.download,
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Unduh PDF belum tersedia di template. Gunakan Bagikan Resi.'),
                  ),
                ),
              ),
            ),
          ],
        ),
        AppSpacing.gapSm,
        PrimaryButton(
          key: const ValueKey('qris-done'),
          label: 'Selesai & Transaksi Baru',
          icon: Symbols.home,
          onPressed: onDone,
        ),
      ],
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.label, required this.value, this.strong = false, this.valueColor});
  final String label;
  final String value;
  final bool strong;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 4, child: Text(label, style: AppTypography.bodySm)),
        Expanded(
          flex: 6,
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: (strong ? AppTypography.amount : AppTypography.labelMd).copyWith(
              color: valueColor,
              fontFeatures: AppTypography.numericFeatures,
            ),
          ),
        ),
      ],
    ),
  );
}
