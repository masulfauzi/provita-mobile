import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/files/file_saver.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/transactions/presentation/widgets/periode_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

Future<void> showRekeningKoranSheet(BuildContext context, Rekening rekening, Periode periode) =>
    showProvitaBottomSheet<void>(
      context: context,
      title: 'Rekening Koran (PDF)',
      builder: (context) => RekeningKoranSheet(rekening: rekening, periode: periode),
    );

/// Mengunduh PDF rekening koran lalu menyimpan atau membagikannya.
class RekeningKoranSheet extends ConsumerStatefulWidget {
  const RekeningKoranSheet({required this.rekening, required this.periode, super.key});
  final Rekening rekening;
  final Periode periode;

  @override
  ConsumerState<RekeningKoranSheet> createState() => _RekeningKoranSheetState();
}

enum _Aksi { simpan, bagikan }

class _RekeningKoranSheetState extends ConsumerState<RekeningKoranSheet> {
  late Periode _periode = widget.periode;
  _Aksi? _berjalan;
  RekeningKoran? _file;
  String? _error;

  Future<void> _jalankan(_Aksi aksi) async {
    setState(() {
      _berjalan = aksi;
      _error = null;
    });
    final saver = ref.read(fileSaverProvider);
    final messenger = ScaffoldMessenger.of(context);
    String? error;
    final file = _file ?? await _unduh();
    if (!mounted) return;
    if (file != null) {
      try {
        switch (aksi) {
          case _Aksi.simpan:
            if (await saver.simpanPdf(file.namaFile, file.bytes)) {
              messenger.showSnackBar(const SnackBar(content: Text('Rekening koran tersimpan.')));
              if (mounted) Navigator.of(context).pop();
              return;
            }
          case _Aksi.bagikan:
            await saver.bagikanPdf(file.namaFile, file.bytes);
        }
      } on Object {
        error = 'File tidak bisa disimpan atau dibagikan di perangkat ini.';
      }
    }
    if (!mounted) return;
    setState(() {
      _berjalan = null;
      _error = error ?? _error;
    });
  }

  Future<RekeningKoran?> _unduh() async {
    final result = await ref.read(accountsRepositoryProvider).unduhRekeningKoran(widget.rekening, _periode);
    switch (result) {
      case Success(:final value):
        return _file = value;
      case Err(:final failure):
        _error = failure.message;
        return null;
    }
  }

  Future<void> _gantiPeriode() async {
    final dipilih = await showPeriodeSheet(context, _periode);
    if (dipilih == null || !mounted) return;
    setState(() {
      _periode = dipilih;
      _file = null;
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bisaSimpan = ref.watch(fileSaverProvider).bisaSimpan;
    final sibuk = _berjalan != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '${widget.rekening.nama} • ${formatRekening(widget.rekening.nomor)}',
          style: AppTypography.titleMd,
        ),
        AppSpacing.gapXs,
        const Text('Berisi semua transaksi pada periode, tanpa filter.', style: AppTypography.bodySm),
        AppSpacing.gapMd,
        SecondaryButton(
          key: const ValueKey('koran-periode'),
          label: _periode.rentang,
          icon: Symbols.date_range,
          onPressed: sibuk ? null : _gantiPeriode,
        ),
        if (_error != null) ...[
          AppSpacing.gapMd,
          MessageBanner(key: const ValueKey('koran-error'), message: _error!, tone: BannerTone.error),
        ],
        AppSpacing.gapLg,
        if (bisaSimpan) ...[
          PrimaryButton(
            key: const ValueKey('koran-simpan'),
            label: 'Simpan ke Perangkat',
            icon: Symbols.download,
            loading: _berjalan == _Aksi.simpan,
            onPressed: sibuk ? null : () => _jalankan(_Aksi.simpan),
          ),
          AppSpacing.gapSm,
          SecondaryButton(
            key: const ValueKey('koran-bagikan'),
            label: 'Bagikan',
            icon: Symbols.share,
            loading: _berjalan == _Aksi.bagikan,
            onPressed: sibuk ? null : () => _jalankan(_Aksi.bagikan),
          ),
        ] else
          PrimaryButton(
            key: const ValueKey('koran-bagikan'),
            label: 'Simpan atau Bagikan',
            icon: Symbols.ios_share,
            loading: _berjalan == _Aksi.bagikan,
            onPressed: sibuk ? null : () => _jalankan(_Aksi.bagikan),
          ),
      ],
    );
  }
}
