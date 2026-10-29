import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/notifications/domain/entities/notifikasi.dart';
import 'package:bank_provita/features/notifications/presentation/providers/notifications_providers.dart';
import 'package:bank_provita/features/notifications/presentation/widgets/notification_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

class NotificationsPage extends ConsumerStatefulWidget {
  const NotificationsPage({super.key});

  @override
  ConsumerState<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends ConsumerState<NotificationsPage> {
  bool _showTip = true;

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(notificationListProvider);
    final unread = ref.watch(unreadNotificationTotalProvider);
    final controller = ref.read(notificationListProvider.notifier);
    final all = async.value ?? const <Notifikasi>[];
    int unreadOf(KategoriNotifikasi k) => all.where((n) => n.kategori == k && !n.dibaca).length;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const BrandHeader(),
              Padding(
                padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.md, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Notifikasi', style: AppTypography.headlineLg),
                          Text(
                            unread == 0 ? 'Semua sudah dibaca' : '$unread Belum Dibaca',
                            style: AppTypography.bodySm.copyWith(color: AppColors.deepTeal),
                          ),
                        ],
                      ),
                    ),
                    TextButton.icon(
                      key: const ValueKey('notif-mark-all'),
                      onPressed: unread == 0
                          ? null
                          : () async {
                              await controller.markAllRead();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Semua notifikasi ditandai dibaca!')),
                                );
                              }
                            },
                      icon: const Icon(Symbols.done_all, size: 18),
                      label: const Text('Tandai Dibaca'),
                    ),
                  ],
                ),
              ),
              if (_showTip)
                Padding(
                  padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.md, 0),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.gutter, AppSpacing.xs, 0, AppSpacing.xs),
                    decoration: const BoxDecoration(color: AppColors.amberTint, borderRadius: AppRadius.brMd),
                    child: Row(
                      children: [
                        const Icon(Symbols.lightbulb, size: 18, color: AppColors.tertiary),
                        AppSpacing.gapSm,
                        Expanded(
                          child: Text(
                            'Geser kartu ke kiri untuk hapus, ke kanan untuk tandai dibaca, atau ketuk dot hijau.',
                            style: AppTypography.bodySm.copyWith(color: AppColors.onTertiaryContainer),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Tutup tips',
                          onPressed: () => setState(() => _showTip = false),
                          icon: const Icon(Symbols.close, size: 18),
                        ),
                      ],
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.surfaceContainer,
                    borderRadius: AppRadius.brMd,
                  ),
                  child: TabBar(
                    tabs: [
                      _TabLabel(label: 'Transaksi', count: unreadOf(KategoriNotifikasi.transaksi)),
                      _TabLabel(label: 'Info & Sekolah', count: unreadOf(KategoriNotifikasi.info)),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: switch (async) {
                  AsyncData() => TabBarView(
                    children: [
                      for (final k in KategoriNotifikasi.values)
                        _NotificationList(items: all.where((n) => n.kategori == k).toList()),
                    ],
                  ),
                  AsyncError(:final error) => ErrorState(
                    error: error,
                    onRetry: () => ref.invalidate(notificationListProvider),
                  ),
                  _ => const ShimmerList(count: 5),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabLabel extends StatelessWidget {
  const _TabLabel({required this.label, required this.count});
  final String label;
  final int count;

  @override
  Widget build(BuildContext context) => Tab(
    height: 40,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
        if (count > 0) ...[
          AppSpacing.gapXs,
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
            decoration: const BoxDecoration(color: AppColors.deepTeal, borderRadius: AppRadius.brFull),
            child: Text('$count', style: AppTypography.labelSm.copyWith(color: AppColors.white)),
          ),
        ],
      ],
    ),
  );
}

class _NotificationList extends ConsumerWidget {
  const _NotificationList({required this.items});
  final List<Notifikasi> items;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(notificationListProvider.notifier);
    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(notificationListProvider);
        await ref.read(notificationListProvider.future).catchError((_) => const <Notifikasi>[]);
      },
      child: items.isEmpty
          ? ListView(
              children: [
                EmptyState(
                  icon: Symbols.notifications_off,
                  title: 'Semua Bersih!',
                  message: 'Tidak ada notifikasi baru untuk saat ini. Transaksi dan pengumuman sekolah akan muncul di sini.',
                  secondaryLabel: 'Muat Ulang Contoh Data',
                  onSecondary: () {
                    ref.read(mockServerProvider).reset();
                    ref.read(dataRevisionProvider.notifier).bump();
                  },
                ),
              ],
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.xl),
              itemCount: items.length + 1,
              separatorBuilder: (_, _) => AppSpacing.gapGutter,
              itemBuilder: (context, i) {
                if (i == items.length) return const _HelpCard();
                final n = items[i];
                return NotificationCard(
                  notifikasi: n,
                  onTap: () {
                    if (!n.dibaca) controller.markRead(n.id);
                  },
                  onToggleRead: () => controller.markRead(n.id, read: !n.dibaca),
                  onDelete: () {
                    controller.delete(n.id);
                    ScaffoldMessenger.of(context)
                        .showSnackBar(const SnackBar(content: Text('Notifikasi dihapus')));
                  },
                );
              },
            ),
    );
  }
}

class _HelpCard extends StatelessWidget {
  const _HelpCard();

  @override
  Widget build(BuildContext context) => const ProvitaCard(
    color: AppColors.slate100,
    child: Row(
      children: [
        Icon(Symbols.help, color: AppColors.deepTeal),
        AppSpacing.gapGutter,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Ada kendala notifikasi?', style: AppTypography.labelMd),
              Text('Hubungi layanan Bank Mini Ruang Akuntansi 1', style: AppTypography.bodySm),
            ],
          ),
        ),
      ],
    ),
  );
}
