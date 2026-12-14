import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/qr_receive/domain/entities/receive_qr.dart';
import 'package:bank_provita/features/qr_receive/presentation/providers/qr_receive_providers.dart';
import 'package:bank_provita/features/qr_receive/presentation/widgets/qr_share.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrReceivePage extends ConsumerStatefulWidget {
  const QrReceivePage({super.key});

  @override
  ConsumerState<QrReceivePage> createState() => _QrReceivePageState();
}

class _QrReceivePageState extends ConsumerState<QrReceivePage> {
  final GlobalKey<State<StatefulWidget>> _qrKey = GlobalKey();

  Rekening? _selected(List<Rekening> list, String? id) =>
      list.where((r) => r.id == id).firstOrNull ??
      list.where((r) => r.bisaBayar).firstOrNull ??
      list.firstOrNull;

  Future<void> _run(Future<void> Function() action, String success) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await action();
      messenger.showSnackBar(SnackBar(content: Text(success)));
    } on Object catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Gagal: $e')));
    }
  }

  Future<void> _pickRekening(List<Rekening> list, Rekening? current) async {
    final picked = await showProvitaBottomSheet<Rekening>(
      context: context,
      title: 'Rekening Penerima',
      builder: (context) => Column(
        children: [
          for (final r in list)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: TintedIcon(
                icon: r.bisaBayar ? Symbols.account_balance_wallet : Symbols.savings,
                size: 40,
                iconSize: 20,
              ),
              title: Text('${r.nama} (${samarkanNomor(r.nomor)})'),
              subtitle: Text('${r.bisaBayar ? 'Saldo Aktif' : 'Saldo Terkunci'}: ${rupiah(r.saldo)}'),
              trailing: r.id == current?.id
                  ? const Icon(Symbols.check_circle, color: AppColors.primary, fill: 1)
                  : (r.bisaBayar ? null : const StatusBadge(label: 'Khusus SPP', tone: BadgeTone.warning)),
              onTap: () => Navigator.pop(context, r),
            ),
        ],
      ),
    );
    if (picked != null) ref.read(receiveSettingsControllerProvider.notifier).selectRekening(picked.id);
  }

  Future<void> _setFixed(ReceiveSettings settings) async {
    final result = await showProvitaBottomSheet<(int, String)>(
      context: context,
      title: 'Atur Nominal Tetap',
      builder: (context) => _FixedAmountForm(initial: settings.nominal, initialNote: settings.catatan),
    );
    if (result != null) ref.read(receiveSettingsControllerProvider.notifier).setFixed(result.$1, result.$2);
  }

  @override
  Widget build(BuildContext context) {
    final nasabah = ref.watch(sessionProvider)?.nasabah;
    final rekening = ref.watch(rekeningListProvider);
    final settings = ref.watch(receiveSettingsControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Terima Transfer')),
      body: switch (rekening) {
        AsyncData(:final value) when nasabah != null && value.isNotEmpty => _content(
          nasabah,
          value,
          settings,
        ),
        AsyncError(:final error) => ErrorState(
          error: error,
          onRetry: () => ref.invalidate(rekeningListProvider),
        ),
        AsyncData() => const EmptyState(
          title: 'Belum Ada Rekening',
          message: 'Hubungi Bank Mini untuk membuka rekening.',
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }

  Widget _content(Nasabah nasabah, List<Rekening> list, ReceiveSettings settings) {
    final rek = _selected(list, settings.rekeningId)!;
    final qr = ReceiveQr(
      nomorRekening: rek.nomor,
      nama: nasabah.nama,
      nominal: settings.nominal,
      catatan: settings.catatan,
    );
    final fixed = settings.nominal != null;

    return ListView(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.xl),
      children: [
        // Tab Scan QR / QR Saya.
        Container(
          padding: const EdgeInsets.all(4),
          decoration: const BoxDecoration(color: AppColors.hairline, borderRadius: AppRadius.brMd),
          child: Row(
            children: [
              Expanded(
                child: TextButton.icon(
                  onPressed: () => context.pushReplacement(AppRoutes.scan),
                  icon: const Icon(Symbols.qr_code_scanner, size: 18),
                  label: const Text('Scan QR'),
                  style: TextButton.styleFrom(foregroundColor: AppColors.muted),
                ),
              ),
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    borderRadius: AppRadius.brBase,
                    boxShadow: AppShadows.card,
                  ),
                  child: TextButton.icon(
                    onPressed: null,
                    icon: const Icon(Symbols.qr_code_2, size: 18, color: AppColors.primary),
                    label: Text('QR Saya', style: AppTypography.labelMd.copyWith(color: AppColors.primary)),
                  ),
                ),
              ),
            ],
          ),
        ),
        AppSpacing.gapMd,
        ProvitaCard(
          onTap: list.length > 1 ? () => _pickRekening(list, rek) : null,
          padding: const EdgeInsets.all(AppSpacing.gutter),
          child: Row(
            children: [
              const TintedIcon(icon: Symbols.account_balance_wallet, size: 40, iconSize: 20),
              AppSpacing.gapGutter,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            rek.nama,
                            style: AppTypography.labelMd,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (rek.label != null) ...[
                          AppSpacing.gapXs,
                          StatusBadge(label: rek.label!, tone: BadgeTone.brand),
                        ],
                      ],
                    ),
                    Text(
                      '${samarkanNomor(rek.nomor)} • Saldo: ${rupiah(rek.saldo)}',
                      style: AppTypography.bodySm,
                    ),
                  ],
                ),
              ),
              if (list.length > 1) const Icon(Symbols.expand_more),
            ],
          ),
        ),
        AppSpacing.gapMd,
        RepaintBoundary(
          key: _qrKey,
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: const BoxDecoration(
              color: AppColors.white,
              borderRadius: AppRadius.brXl,
              boxShadow: AppShadows.card,
              border: AppShadows.cardBorder,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const ProvitaLogo(size: 28),
                    AppSpacing.gapSm,
                    Text('Bank Provita', style: AppTypography.labelMd.copyWith(color: AppColors.primary)),
                    const Spacer(),
                    const StatusBadge(label: 'Antar-Nasabah', tone: BadgeTone.neutral),
                  ],
                ),
                AppSpacing.gapMd,
                QrImageView(
                  key: const ValueKey('qr-image'),
                  data: qr.toPayload(),
                  size: 220,
                  backgroundColor: AppColors.white,
                  eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: AppColors.ink),
                  dataModuleStyle: const QrDataModuleStyle(
                    dataModuleShape: QrDataModuleShape.square,
                    color: AppColors.ink,
                  ),
                ),
                AppSpacing.gapMd,
                Text(nasabah.nama, style: AppTypography.titleMd),
                Text(
                  '${nasabah.sekolah}${nasabah.kelas == null ? '' : ' • ${nasabah.peran == Peran.siswa ? 'Kelas ' : ''}${nasabah.kelas}'}',
                  style: AppTypography.bodySm,
                  textAlign: TextAlign.center,
                ),
                AppSpacing.gapSm,
                InkWell(
                  borderRadius: AppRadius.brFull,
                  onTap: () async {
                    await Clipboard.setData(ClipboardData(text: rek.nomor));
                    if (mounted) {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(const SnackBar(content: Text('Berhasil disalin!')));
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${rek.nomor.substring(0, 4)} •••• ${rek.nomor.substring(rek.nomor.length - 2)}',
                          style: AppTypography.titleMd.copyWith(
                            letterSpacing: 1.5,
                            fontFeatures: AppTypography.numericFeatures,
                          ),
                        ),
                        AppSpacing.gapXs,
                        const Icon(Symbols.content_copy, size: 16, color: AppColors.primary),
                      ],
                    ),
                  ),
                ),
                if (fixed) ...[
                  AppSpacing.gapSm,
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.gutter,
                      vertical: AppSpacing.sm,
                    ),
                    decoration: const BoxDecoration(
                      color: AppColors.primarySoftStrong,
                      borderRadius: AppRadius.brMd,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Symbols.payments, size: 18, color: AppColors.primary),
                        AppSpacing.gapSm,
                        const Text('Nominal Terkunci ', style: AppTypography.bodySm),
                        Text(
                          rupiah(settings.nominal!),
                          style: AppTypography.amount.copyWith(fontSize: 14, color: AppColors.primary),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        AppSpacing.gapMd,
        SegmentedButton<bool>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(value: false, label: Text('Nominal Fleksibel')),
            ButtonSegment(value: true, label: Text('Nominal Tetap')),
          ],
          selected: {fixed},
          onSelectionChanged: (s) {
            if (s.first) {
              _setFixed(settings);
            } else {
              ref.read(receiveSettingsControllerProvider.notifier).setFlexible();
            }
          },
        ),
        AppSpacing.gapSm,
        Text(
          fixed
              ? 'Pembayar akan mengirim tepat ${rupiah(settings.nominal!)}${settings.catatan.isEmpty ? '' : ' • ${settings.catatan}'}.'
              : 'Scan kode QR untuk transfer langsung. Pembayar dapat menentukan jumlah saldo yang dikirim.',
          style: AppTypography.bodySm,
          textAlign: TextAlign.center,
        ),
        if (fixed)
          TextButton.icon(
            onPressed: () => _setFixed(settings),
            icon: const Icon(Symbols.edit, size: 16),
            label: const Text('Ubah'),
          ),
        AppSpacing.gapMd,
        Row(
          children: [
            Expanded(
              child: SecondaryButton(
                label: 'Simpan Gambar',
                icon: Symbols.download,
                onPressed: () => _run(() => saveQrToGallery(_qrKey), 'QR tersimpan di galeri'),
              ),
            ),
            AppSpacing.gapSm,
            Expanded(
              child: PrimaryButton(
                label: 'Bagikan QR',
                icon: Symbols.share,
                onPressed: () => _run(
                  () => shareQr(
                    _qrKey,
                    'Transfer ke ${nasabah.nama} (${samarkanNomor(rek.nomor)}) lewat Bank Provita',
                  ),
                  'QR siap dibagikan',
                ),
              ),
            ),
          ],
        ),
        AppSpacing.gapMd,
        ProvitaCard(
          color: AppColors.successSoft,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Symbols.verified_user, color: AppColors.successInk),
              AppSpacing.gapSm,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bebas Biaya Admin',
                      style: AppTypography.labelMd.copyWith(color: AppColors.successInk),
                    ),
                    const Text(
                      'Tunjukkan kode QR ini ke teman atau sesama nasabah Bank Provita untuk menerima transfer '
                      'secara instan tanpa potongan biaya administrasi. (Transfer antar-siswa masih simulasi.)',
                      style: AppTypography.bodySm,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FixedAmountForm extends StatefulWidget {
  const _FixedAmountForm({this.initial, this.initialNote = ''});
  final int? initial;
  final String initialNote;

  @override
  State<_FixedAmountForm> createState() => _FixedAmountFormState();
}

class _FixedAmountFormState extends State<_FixedAmountForm> {
  late final _amount = TextEditingController(text: widget.initial?.toString() ?? '');
  late final _note = TextEditingController(text: widget.initialNote);

  static const _quick = [(10000, '10rb'), (15000, '15rb (Kas)'), (25000, '25rb'), (50000, '50rb')];

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final value = int.tryParse(_amount.text) ?? 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _amount,
          autofocus: true,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(8)],
          onChanged: (_) => setState(() {}),
          style: AppTypography.headlineSm.copyWith(fontFeatures: AppTypography.numericFeatures),
          decoration: const InputDecoration(labelText: 'Nominal Transfer (Rp)', prefixText: 'Rp '),
        ),
        AppSpacing.gapSm,
        Wrap(
          spacing: AppSpacing.sm,
          children: [
            for (final (n, label) in _quick)
              ChoiceChip(
                label: Text(label),
                selected: value == n,
                labelStyle: AppTypography.labelMd.copyWith(
                  color: value == n ? AppColors.white : AppColors.ink,
                ),
                onSelected: (_) => setState(() => _amount.text = '$n'),
              ),
          ],
        ),
        AppSpacing.gapMd,
        TextField(
          controller: _note,
          maxLength: 40,
          decoration: const InputDecoration(labelText: 'Catatan Transaksi (Opsional)'),
        ),
        Row(
          children: [
            Expanded(
              child: SecondaryButton(label: 'Batal', onPressed: () => Navigator.pop(context)),
            ),
            AppSpacing.gapSm,
            Expanded(
              child: PrimaryButton(
                label: 'Terapkan QR',
                onPressed: value < 1000 ? null : () => Navigator.pop(context, (value, _note.text.trim())),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
