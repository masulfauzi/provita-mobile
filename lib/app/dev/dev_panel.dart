import 'package:bank_provita/app/router.dart';
import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/entities/saved_account.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/storage/secure_store.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Tombol melayang "DEV" (hanya bila `ENABLE_DEV_PANEL=true`) untuk mengganti
/// skenario mock, mereset data, dan berganti peran Siswa/Guru.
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

class _DevPanelSheet extends ConsumerWidget {
  const _DevPanelSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final env = ref.watch(envProvider);
    final scenario = ref.watch(mockScenarioProvider);
    final session = ref.watch(sessionProvider);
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
          subtitle: const Text('Kembalikan saldo, notifikasi, PIN, dan perangkat ke data awal'),
          onTap: () {
            ref.read(mockServerProvider).reset();
            refreshData();
            messenger.showSnackBar(const SnackBar(content: Text('Data mock direset')));
          },
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Symbols.switch_account),
          title: const Text('Ganti peran'),
          subtitle: Text(
            session == null
                ? 'Pilih akun contoh untuk layar login'
                : 'Sekarang: ${session.nasabah.peran.label} — keluar & pilih akun lain',
          ),
          trailing: SegmentedButton<Peran>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: Peran.siswa, label: Text('Siswa')),
              ButtonSegment(value: Peran.guru, label: Text('Guru')),
            ],
            selected: {session?.nasabah.peran ?? Peran.siswa},
            onSelectionChanged: (s) => _switchRole(context, ref, s.first),
          ),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Symbols.widgets),
          title: const Text('Galeri komponen'),
          onTap: () {
            Navigator.of(context).pop();
            ref.read(routerProvider).push(AppRoutes.devGallery);
          },
        ),
        AppSpacing.gapSm,
        const Text(
          'Akun contoh: NIS 0075849201 (siswa), NIP 198703152010011004 (guru), PIN 123456.',
          style: AppTypography.bodySm,
        ),
      ],
    );
  }

  Future<void> _switchRole(BuildContext context, WidgetRef ref, Peran peran) async {
    final users = await ref.read(mockServerProvider).loadList('auth/users.json');
    final user = users.firstWhere((u) => u['peran'] == peran.name);
    await ref
        .read(secureStoreProvider)
        .writeSavedAccount(
          SavedAccount(
            nomorInduk: user['nomor_induk'] as String,
            nama: user['nama'] as String,
            peran: peran,
            kelas: user['kelas'] as String?,
          ),
        );
    await ref.read(sessionProvider.notifier).end();
    if (context.mounted) Navigator.of(context).pop();
    ref.read(routerProvider).go(AppRoutes.login);
  }
}
