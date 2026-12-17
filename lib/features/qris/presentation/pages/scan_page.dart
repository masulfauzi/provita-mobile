import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/qris/presentation/providers/qris_providers.dart';
import 'package:bank_provita/features/qris/presentation/widgets/scan_state_panels.dart';
import 'package:bank_provita/features/qris/presentation/widgets/scanner_overlay.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

enum _ScanView { camera, invalid }

/// Simulasi pemindai QRIS, tanpa kamera dan galeri: plugin-nya membawa izin kamera
/// dan foto ke rilis toko, padahal fitur ini mati di sana (lihat docs/rilis.md).
/// QR dipilih lewat QR contoh atau kode bayar.
class ScanPage extends ConsumerStatefulWidget {
  const ScanPage({super.key});

  @override
  ConsumerState<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends ConsumerState<ScanPage> {
  _ScanView _view = _ScanView.camera;
  String _invalidReason = '';
  bool _busy = false;

  Future<void> _handle(String raw) async {
    if (_busy) return;
    setState(() => _busy = true);
    final outcome = await evaluateQr(ref.read(qrisRepositoryProvider), raw);
    if (!mounted) return;
    switch (outcome) {
      case ScanValid():
        await context.push(AppRoutes.qrisPay, extra: outcome);
        if (mounted) _resume();
      case ScanInvalid(:final reason):
        setState(() {
          _view = _ScanView.invalid;
          _invalidReason = reason;
          _busy = false;
        });
      case ScanFailed(:final failure):
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(failure.message)));
        _resume();
    }
  }

  void _resume() => setState(() {
    _view = _ScanView.camera;
    _busy = false;
  });

  Future<void> _manualCode() async {
    final code = await showProvitaBottomSheet<String>(
      context: context,
      title: 'Masukkan Kode Bayar',
      builder: (context) => const _ManualCodeForm(),
    );
    if (code == null || code.isEmpty) return;
    final result = await ref.read(qrisRepositoryProvider).resolveManualCode(code);
    if (!mounted) return;
    final raw = result.valueOrNull;
    if (raw == null) {
      setState(() {
        _view = _ScanView.invalid;
        _invalidReason = 'Kode bayar tidak terdaftar';
      });
    } else {
      await _handle(raw);
    }
  }

  @override
  Widget build(BuildContext context) {
    final env = ref.watch(envProvider);
    final utama = ref.watch(rekeningListProvider).value?.where((r) => r.bisaBayar).firstOrNull;
    final hidden = ref.watch(saldoHiddenProvider);

    return Scaffold(
      backgroundColor: AppColors.ink,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final size = constraints.biggest;
          final side = (size.width * 0.62).clamp(200.0, 280.0);
          final window = Rect.fromCenter(
            center: Offset(size.width / 2, size.height * 0.34),
            width: side,
            height: side,
          );
          // Body Scaffold berukuran longgar; paksa Stack memenuhi layar.
          return Stack(
            fit: StackFit.expand,
            children: [
              if (_view == _ScanView.camera) ...[
                const Positioned.fill(child: ColoredBox(color: AppColors.ink)),
                Positioned.fill(
                  child: IgnorePointer(child: ScannerOverlay(window: window)),
                ),
                Positioned(
                  top: window.bottom + AppSpacing.md,
                  left: AppSpacing.lg,
                  right: AppSpacing.lg,
                  child: Column(
                    children: [
                      Text(
                        'Simulasi tanpa kamera',
                        style: AppTypography.titleMd.copyWith(color: AppColors.white),
                      ),
                      Text(
                        'Gunakan Kode Bayar atau QR contoh di bawah.',
                        textAlign: TextAlign.center,
                        style: AppTypography.bodySm.copyWith(color: AppColors.whiteMuted),
                      ),
                    ],
                  ),
                ),
              ],
              if (_view != _ScanView.camera)
                Positioned.fill(
                  child: ColoredBox(
                    color: AppColors.canvas,
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 56),
                        child: InvalidQrPanel(
                          reason: _invalidReason,
                          onRetry: _resume,
                          onHelp: () => _showHelp(context),
                        ),
                      ),
                    ),
                  ),
                ),
              // Header.
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
                    child: Row(
                      children: [
                        _RoundButton(
                          icon: Symbols.arrow_back,
                          tooltip: 'Kembali',
                          onTap: () => context.pop(),
                          dark: _view == _ScanView.camera,
                        ),
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'QRIS',
                                style: AppTypography.titleMd.copyWith(
                                  color: _view == _ScanView.camera ? AppColors.white : AppColors.ink,
                                ),
                              ),
                              Text(
                                'Standar Nasional Bank Indonesia',
                                style: AppTypography.labelSm.copyWith(
                                  color: _view == _ScanView.camera ? AppColors.whiteMuted : AppColors.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        _RoundButton(
                          icon: Symbols.help,
                          tooltip: 'Bantuan',
                          onTap: () => _showHelp(context),
                          dark: _view == _ScanView.camera,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (_view == _ScanView.camera)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _ModeTabs(onQrSaya: () => context.pushReplacement(AppRoutes.qrReceive)),
                          AppSpacing.gapMd,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _ToolButton(
                                key: const ValueKey('scan-manual'),
                                icon: Symbols.keyboard,
                                label: 'Kode Bayar',
                                onTap: _manualCode,
                              ),
                            ],
                          ),
                          AppSpacing.gapMd,
                          if (env.useMock) _SampleButton(onPick: _handle),
                          if (utama != null)
                            ProvitaCard(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.md,
                                vertical: AppSpacing.gutter,
                              ),
                              child: Row(
                                children: [
                                  const Icon(Symbols.account_balance_wallet, color: AppColors.primary),
                                  AppSpacing.gapGutter,
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Saldo ${utama.nama}', style: AppTypography.bodySm),
                                        Text(
                                          hidden ? 'Rp ••••••' : rupiah(utama.saldo),
                                          style: AppTypography.amount,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              if (_busy)
                const Positioned.fill(
                  child: ColoredBox(
                    color: AppColors.scrim,
                    child: Center(child: CircularProgressIndicator(color: AppColors.white)),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  void _showHelp(BuildContext context) => showProvitaBottomSheet<void>(
    context: context,
    title: 'Bantuan QRIS',
    builder: (context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pindai QRIS resmi yang terpasang di kantin dan koperasi SMKN 2. Bila QR tidak terbaca, '
          'gunakan "Kode Bayar" yang tertera di bawah QR atau minta bantuan kasir Bank Mini '
          '(Gedung Akuntansi Lt. 1).',
          style: AppTypography.bodyMd,
        ),
        AppSpacing.gapMd,
        Text(
          'Catatan: pembayaran QRIS di aplikasi ini masih simulasi dengan data contoh.',
          style: AppTypography.bodySm.copyWith(color: AppColors.warningInk),
        ),
        AppSpacing.gapMd,
        PrimaryButton(label: 'Tutup', onPressed: () => Navigator.pop(context)),
      ],
    ),
  );
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.icon, required this.tooltip, required this.onTap, required this.dark});
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool dark;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: tooltip,
    onPressed: onTap,
    style: IconButton.styleFrom(backgroundColor: dark ? AppColors.whiteGlass : AppColors.white),
    icon: Icon(icon, color: dark ? AppColors.white : AppColors.ink),
  );
}

class _ModeTabs extends StatelessWidget {
  const _ModeTabs({required this.onQrSaya});
  final VoidCallback onQrSaya;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(4),
    decoration: const BoxDecoration(color: AppColors.whiteGlass, borderRadius: AppRadius.brFull),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
          decoration: const BoxDecoration(color: AppColors.white, borderRadius: AppRadius.brFull),
          child: Row(
            children: [
              const Icon(Symbols.qr_code_scanner, size: 18, color: AppColors.primary),
              AppSpacing.gapXs,
              Text('Scan QRIS', style: AppTypography.labelMd.copyWith(color: AppColors.primary)),
            ],
          ),
        ),
        InkWell(
          onTap: onQrSaya,
          borderRadius: AppRadius.brFull,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
            child: Row(
              children: [
                const Icon(Symbols.qr_code_2, size: 18, color: AppColors.white),
                AppSpacing.gapXs,
                Text('QR Saya', style: AppTypography.labelMd.copyWith(color: AppColors.white)),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class _ToolButton extends StatelessWidget {
  const _ToolButton({required this.icon, required this.label, required this.onTap, super.key});
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: AppRadius.brMd,
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(color: AppColors.whiteGlass, shape: BoxShape.circle),
            child: Icon(icon, color: onTap == null ? AppColors.subtle : AppColors.white),
          ),
          const SizedBox(height: 4),
          Text(label, style: AppTypography.labelSm.copyWith(color: AppColors.white)),
        ],
      ),
    ),
  );
}

/// Daftar QR contoh (mode mock) agar alur bisa dicoba di emulator tanpa kamera.
class _SampleButton extends ConsumerWidget {
  const _SampleButton({required this.onPick});
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final samples = ref.watch(qrisSamplesProvider).value ?? const [];
    if (samples.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: TextButton.icon(
        key: const ValueKey('scan-sample'),
        style: TextButton.styleFrom(foregroundColor: AppColors.warningInk),
        icon: const Icon(Symbols.science, size: 18),
        label: const Text('Gunakan QR contoh (simulasi)'),
        onPressed: () async {
          final raw = await showProvitaBottomSheet<String>(
            context: context,
            title: 'QR Contoh',
            builder: (context) => Column(
              children: [
                for (final s in samples)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Symbols.qr_code_2, color: AppColors.primary),
                    title: Text(s.label),
                    onTap: () => Navigator.pop(context, s.payload),
                  ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Symbols.broken_image, color: AppColors.dangerInk),
                  title: const Text('QR rusak (CRC salah)'),
                  onTap: () => Navigator.pop(
                    context,
                    '${samples.first.payload.substring(0, samples.first.payload.length - 4)}0000',
                  ),
                ),
              ],
            ),
          );
          if (raw != null) onPick(raw);
        },
      ),
    );
  }
}

class _ManualCodeForm extends StatefulWidget {
  const _ManualCodeForm();

  @override
  State<_ManualCodeForm> createState() => _ManualCodeFormState();
}

class _ManualCodeFormState extends State<_ManualCodeForm> {
  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const Text(
        'Masukkan NMID / kode bayar yang tertera di bawah QR merchant.',
        style: AppTypography.bodyMd,
      ),
      AppSpacing.gapMd,
      TextField(
        key: const ValueKey('manual-code-field'),
        controller: _text,
        autofocus: true,
        textCapitalization: TextCapitalization.characters,
        decoration: const InputDecoration(
          hintText: 'Contoh: ID102030405060',
          prefixIcon: Icon(Symbols.keyboard),
        ),
      ),
      AppSpacing.gapMd,
      PrimaryButton(label: 'Lanjutkan', onPressed: () => Navigator.pop(context, _text.text.trim())),
    ],
  );
}
