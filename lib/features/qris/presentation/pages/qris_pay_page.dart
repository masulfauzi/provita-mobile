import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/security/secure_screen.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/qris/presentation/providers/qris_providers.dart';
import 'package:bank_provita/features/qris/presentation/widgets/qris_steps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

class QrisPayPage extends ConsumerStatefulWidget {
  const QrisPayPage({required this.scan, super.key});
  final ScanValid scan;

  @override
  ConsumerState<QrisPayPage> createState() => _QrisPayPageState();
}

class _QrisPayPageState extends ConsumerState<QrisPayPage> {
  bool _biometricAvailable = false;

  QrisPaymentProvider get _provider => qrisPaymentProvider(widget.scan);
  QrisPayment get _ctrl => ref.read(_provider.notifier);

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final ok = await _ctrl.canUseBiometric();
      if (mounted) setState(() => _biometricAvailable = ok);
    });
  }

  List<Rekening> get _payable =>
      (ref.read(rekeningListProvider).value ?? const <Rekening>[]).where((r) => r.bisaBayar).toList();

  Future<void> _pickSource() async {
    final current = ref.read(_provider).source;
    final picked = await showProvitaBottomSheet<Rekening>(
      context: context,
      title: 'Pilih Sumber Dana',
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final r in _payable)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(r.nama),
              subtitle: Text('${samarkanNomor(r.nomor)} • ${rupiah(r.saldo)}'),
              trailing: r.id == current?.id
                  ? const Icon(Symbols.check_circle, color: AppColors.primary)
                  : null,
              onTap: () => Navigator.pop(context, r),
            ),
          AppSpacing.gapSm,
          const Text(
            'Tabungan berjangka & deposito tidak dapat dipakai untuk pembayaran.',
            style: AppTypography.bodySm,
          ),
        ],
      ),
    );
    if (picked != null) _ctrl.setSource(picked);
  }

  Future<void> _editNote() async {
    final controller = TextEditingController(text: ref.read(_provider).note);
    final note = await showProvitaBottomSheet<String>(
      context: context,
      title: 'Catatan Transaksi',
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: controller,
            autofocus: true,
            maxLength: 60,
            decoration: const InputDecoration(hintText: 'Contoh: Makan siang nasi rames + es teh'),
          ),
          PrimaryButton(label: 'Simpan', onPressed: () => Navigator.pop(context, controller.text.trim())),
        ],
      ),
    );
    controller.dispose();
    if (note != null) _ctrl.setNote(note);
  }

  void _onFailure(Failure? previous, Failure? failure) {
    if (failure == null || failure == previous) return;
    switch (failure.type) {
      case FailureType.insufficientBalance:
        _showInsufficient();
      case FailureType.network || FailureType.timeout || FailureType.server:
        _showNetworkError(failure);
      case FailureType.wrongPin || FailureType.validation:
        break;
      case FailureType.unauthorized ||
          FailureType.forbidden ||
          FailureType.conflict ||
          FailureType.rateLimited ||
          FailureType.locked ||
          FailureType.invalidQr ||
          FailureType.notFound ||
          FailureType.unknown:
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(failure.message)));
    }
  }

  void _showInsufficient() {
    final s = ref.read(_provider);
    showProvitaBottomSheet<void>(
      context: context,
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(
            child: TintedIcon(
              icon: Symbols.account_balance_wallet,
              size: 64,
              iconSize: 32,
              background: AppColors.dangerSoft,
              foreground: AppColors.dangerInk,
            ),
          ),
          AppSpacing.gapMd,
          const Text(
            'Saldo Tabungan Tidak Cukup',
            style: AppTypography.headlineSm,
            textAlign: TextAlign.center,
          ),
          AppSpacing.gapSm,
          Text(
            'Saldo aktif Anda saat ini adalah ${rupiah(s.source?.saldo ?? 0)}, tidak mencukupi untuk '
            'melakukan pembayaran QRIS sebesar ${rupiah(s.amount)}.',
            style: AppTypography.bodyMd,
            textAlign: TextAlign.center,
          ),
          AppSpacing.gapMd,
          Container(
            padding: const EdgeInsets.all(AppSpacing.gutter),
            decoration: const BoxDecoration(color: AppColors.successSoft, borderRadius: AppRadius.brMd),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Symbols.savings, color: AppColors.successInk),
                AppSpacing.gapSm,
                Expanded(
                  child: Text(
                    'Solusi Pengisian Saldo: Lakukan setor tunai langsung di Teller Kasir Bank Mini SMKN 2 '
                    '(Gedung Akuntansi).',
                    style: AppTypography.bodySm.copyWith(color: AppColors.successInk),
                  ),
                ),
              ],
            ),
          ),
          AppSpacing.gapLg,
          PrimaryButton(
            label: 'Saya Mengerti',
            onPressed: () {
              Navigator.pop(context);
              _ctrl.goTo(QrisStep.review);
            },
          ),
          AppSpacing.gapSm,
          if (!s.amountLocked)
            SecondaryButton(
              label: 'Ubah Nominal Pembayaran',
              onPressed: () {
                Navigator.pop(context);
                _ctrl.goTo(QrisStep.nominal);
              },
            ),
        ],
      ),
    );
  }

  void _showNetworkError(Failure failure) {
    showProvitaBottomSheet<void>(
      context: context,
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(
            child: TintedIcon(
              icon: Symbols.error,
              size: 64,
              iconSize: 32,
              background: AppColors.dangerSoft,
              foreground: AppColors.dangerInk,
            ),
          ),
          AppSpacing.gapMd,
          const Text(
            'Transaksi Gagal Diproses',
            style: AppTypography.headlineSm,
            textAlign: TextAlign.center,
          ),
          AppSpacing.gapSm,
          const Text.rich(
            TextSpan(
              style: AppTypography.bodyMd,
              children: [
                TextSpan(
                  text:
                      'Terjadi timeout saat menghubungkan ke gateway QRIS nasional atau sambungan internet '
                      'sekolah terputus. Jangan khawatir, ',
                ),
                TextSpan(
                  text: 'saldo Anda tidak berkurang',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(text: '.'),
              ],
            ),
            textAlign: TextAlign.center,
          ),
          AppSpacing.gapMd,
          Center(
            child: StatusBadge(
              label: 'Kode Masalah: ${failure.code ?? failure.type.name}',
              tone: BadgeTone.danger,
            ),
          ),
          AppSpacing.gapLg,
          PrimaryButton(
            label: 'Coba Kirim Ulang',
            icon: Symbols.refresh,
            onPressed: () {
              Navigator.pop(context);
              _ctrl.goTo(QrisStep.pin);
            },
          ),
          AppSpacing.gapSm,
          SecondaryButton(
            label: 'Batalkan Transaksi',
            onPressed: () {
              Navigator.pop(context);
              context.pop();
            },
          ),
        ],
      ),
    );
  }

  void _back(QrisPayState s) {
    switch (s.step) {
      case QrisStep.nominal || QrisStep.receipt:
        context.pop();
      case QrisStep.review:
        s.amountLocked ? context.pop() : _ctrl.goTo(QrisStep.nominal);
      case QrisStep.pin:
        _ctrl.goTo(QrisStep.review);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(_provider);
    ref.listen<Failure?>(_provider.select((v) => v.failure), _onFailure);
    final rekening = ref.watch(rekeningListProvider);
    if (rekening.value != null && s.source == null) {
      Future.microtask(() => _ctrl.ensureSource(rekening.value!));
    }
    final canPick = _payable.length > 1;
    final nama = ref.watch(sessionProvider)?.nasabah.nama ?? '-';

    return SecureScreen(
      child: PopScope(
        canPop:
            s.step == QrisStep.nominal ||
            s.step == QrisStep.receipt ||
            (s.step == QrisStep.review && s.amountLocked),
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _back(s);
        },
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(icon: const Icon(Symbols.arrow_back), onPressed: () => _back(s)),
            title: const Text('Bayar QRIS'),
          ),
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.sm,
                    AppSpacing.lg,
                    AppSpacing.md,
                  ),
                  child: StepIndicator(
                    steps: const ['Nominal', 'Review', 'PIN', 'Struk'],
                    current: s.step.index,
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.lg),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: KeyedSubtree(
                        key: ValueKey(s.step),
                        child: switch (s.step) {
                          QrisStep.nominal => AmountStep(
                            state: s,
                            onDigits: _ctrl.typeDigits,
                            onDelete: _ctrl.deleteDigit,
                            onQuick: _ctrl.setAmount,
                            onNote: _editNote,
                            onPickSource: canPick ? _pickSource : null,
                            onNext: _ctrl.submitAmount,
                          ),
                          QrisStep.review => ReviewStep(
                            state: s,
                            onConfirm: () => _ctrl.goTo(QrisStep.pin),
                            onChangeAmount: s.amountLocked ? null : () => _ctrl.goTo(QrisStep.nominal),
                            onPickSource: canPick ? _pickSource : null,
                          ),
                          QrisStep.pin => PinStep(
                            state: s,
                            onDigit: _ctrl.addPinDigit,
                            onDelete: _ctrl.deletePinDigit,
                            onBiometric: _biometricAvailable ? _ctrl.payWithBiometric : null,
                            onForgot: () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Reset PIN dilakukan di Ruang Bank Mini SMKN 2.')),
                            ),
                          ),
                          QrisStep.receipt => ReceiptStep(
                            state: s,
                            pengirim: nama,
                            onDone: () => context.go(AppRoutes.home),
                          ),
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
