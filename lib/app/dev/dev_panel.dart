import 'package:bank_provita/app/router.dart';
import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/entities/saved_account.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/storage/secure_store.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Tombol melayang "DEV" (hanya bila `ENABLE_DEV_PANEL=true`) untuk mengganti
/// skenario mock, mereset data, dan berpindah akun contoh.
class DevPanelOverlay extends ConsumerStatefulWidget {
  const DevPanelOverlay({required this.child, super.key});
  final Widget child;

  @override
  ConsumerState<DevPanelOverlay> createState() => _DevPanelOverlayState();
}

class _DevPanelOverlayState extends ConsumerState<DevPanelOverlay> {
  Offset? _position;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final pos = _position ?? Offset(size.width - 60, size.height * 0.62);
    final scenario = ref.watch(mockScenarioProvider);
    return Stack(
      children: [
        widget.child,
        Positioned(
          left: pos.dx,
          top: pos.dy,
          child: GestureDetector(
            onPanUpdate: (d) => setState(() {
              final next = pos + d.delta;
              _position = Offset(next.dx.clamp(0, size.width - 48), next.dy.clamp(40, size.height - 120));
            }),
            child: Material(
              key: const ValueKey('dev-panel-button'),
              color: scenario == MockScenario.normal ? AppColors.ink : AppColors.warningInk,
              shape: const CircleBorder(),
              elevation: 6,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: _open,
                child: const SizedBox.square(
                  dimension: 48,
                  child: Icon(Symbols.developer_mode, color: AppColors.white),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _open() {
    final navContext = rootNavigatorKey.currentContext;
    if (navContext == null) return;
    showProvitaBottomSheet<void>(
      context: navContext,
      title: 'Panel Developer',
      builder: (context) => const _DevPanelSheet(),
    );
  }
}

class _DevPanelSheet extends ConsumerStatefulWidget {
  const _DevPanelSheet();

  @override
  ConsumerState<_DevPanelSheet> createState() => _DevPanelSheetState();
}

class _DevPanelSheetState extends ConsumerState<_DevPanelSheet> {
  @override
  Widget build(BuildContext context) {
    final env = ref.watch(envProvider);
    final scenario = ref.watch(mockScenarioProvider);
    final messenger = ScaffoldMessenger.of(context);

    void refreshData() => ref.read(dataRevisionProvider.notifier).bump();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppSpacing.sm,
          children: [
            StatusBadge(label: 'flavor: ${env.flavor}', tone: BadgeTone.neutral),
            StatusBadge(label: 'data: ${env.dataSource.name}', tone: BadgeTone.info),
          ],
        ),
        AppSpacing.gapMd,
        const Text('Skenario Mock', style: AppTypography.titleMd),
        if (!env.useMock)
          const Text('Skenario hanya berlaku saat DATA_SOURCE=mock.', style: AppTypography.bodySm),
        RadioGroup<MockScenario>(
          groupValue: scenario,
          onChanged: (value) async {
            if (value == null) return;
            await ref.read(mockScenarioProvider.notifier).set(value);
            refreshData();
          },
          child: Column(
            children: [
              for (final s in MockScenario.values)
                RadioListTile<MockScenario>(
                  key: ValueKey('scenario-${s.name}'),
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  value: s,
                  title: Text(s.label, style: AppTypography.labelMd),
                  subtitle: Text(s.description, style: AppTypography.bodySm),
                ),
            ],
          ),
        ),
        const Divider(),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Symbols.restart_alt),
          title: const Text('Reset data mock'),
          subtitle: const Text('Kembalikan akun, rekening, dan mutasi ke data awal'),
          onTap: () {
            ref.read(mockServerProvider).reset();
            refreshData();
            messenger.showSnackBar(const SnackBar(content: Text('Data mock direset')));
          },
        ),
        if (env.useMock) ...[
          SwitchListTile(
            key: const ValueKey('dev-kode-wajib'),
            contentPadding: EdgeInsets.zero,
            title: const Text('Kode aktivasi wajib'),
            subtitle: const Text('Meniru IB_KODE_AKTIVASI_WAJIB=true di server'),
            value: ref.read(mockServerProvider).kodeAktivasiWajib,
            onChanged: (v) => setState(() => ref.read(mockServerProvider).kodeAktivasiWajib = v),
          ),
          const _AkunContoh(),
        ],
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Symbols.widgets),
          title: const Text('Galeri komponen'),
          onTap: () {
            Navigator.of(context).pop();
            ref.read(routerProvider).push(AppRoutes.devGallery);
          },
        ),
      ],
    );
  }
}

/// Akun dari `assets/mock/auth/users.json`; mengetuk mengisi layar login.
class _AkunContoh extends ConsumerWidget {
  const _AkunContoh();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final aktif = ref.watch(sessionProvider)?.nasabah.id;
    return FutureBuilder(
      future: ref.read(mockServerProvider).loadList('auth/users.json'),
      builder: (context, snapshot) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Akun Contoh (password Provita2026)', style: AppTypography.titleMd),
          for (final u in snapshot.data ?? const <Map<String, dynamic>>[])
            ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              leading: Icon(u['id'] == aktif ? Symbols.check_circle : Symbols.switch_account),
              title: Text('${u['nama']} (${u['jenis_nasabah']})'),
              subtitle: Text(
                u['no_hp'] == null
                    ? 'Belum aktivasi: NISN ${u['nisn']}, rekening ${u['nis']}, '
                          'kode ${tampilanKode(u['kode_aktivasi'] as String)}'
                    : '${u['no_hp']}',
              ),
              onTap: u['no_hp'] == null ? null : () => _pakai(context, ref, u),
            ),
        ],
      ),
    );
  }

  Future<void> _pakai(BuildContext context, WidgetRef ref, Map<String, dynamic> u) async {
    await ref
        .read(secureStoreProvider)
        .writeSavedAccount(
          SavedAccount(id: u['id'] as String, noHp: u['no_hp'] as String, nama: u['nama'] as String),
        );
    await ref.read(sessionProvider.notifier).end();
    if (context.mounted) Navigator.of(context).pop();
    ref.read(routerProvider).go(AppRoutes.login);
  }
}
