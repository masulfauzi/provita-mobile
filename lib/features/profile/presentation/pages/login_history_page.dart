import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/profile/presentation/providers/profile_providers.dart';
import 'package:bank_provita/features/profile/presentation/widgets/form_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

/// 10 login terakhir dari semua perangkat, termasuk web.
class LoginHistoryPage extends ConsumerWidget {
  const LoginHistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profil = ref.watch(profilNasabahProvider);
    return FormScaffold(
      title: 'Riwayat Login',
      children: switch (profil) {
        AsyncValue(:final value?) => [
          const MessageBanner(
            message: 'Ada login yang tidak Anda kenali?',
            detail: 'Segera ganti password. Perangkat lain akan otomatis dikeluarkan.',
          ),
          AppSpacing.gapMd,
          ProvitaCard(
            padding: EdgeInsets.zero,
            child: value.riwayatLogin.isEmpty
                ? const EmptyState(
                    icon: Symbols.history,
                    title: 'Belum Ada Riwayat',
                    message: 'Login berikutnya akan tercatat di sini.',
                  )
                : Column(
                    children: [
                      for (final (i, r) in value.riwayatLogin.indexed) ...[
                        if (i > 0) const Divider(indent: AppSpacing.md, endIndent: AppSpacing.md),
                        ListTile(
                          leading: const TintedIcon(icon: Symbols.login, size: 40, iconSize: 20),
                          title: Text(r.perangkat ?? 'Perangkat tidak dikenal', style: AppTypography.labelMd),
                          subtitle: Text([waktuLengkap(r.waktu), if (r.ip != null) 'IP ${r.ip}'].join(' • ')),
                        ),
                      ],
                    ],
                  ),
          ),
        ],
        AsyncError(:final error) => [
          ErrorState(error: error, onRetry: () => ref.invalidate(profilNasabahProvider)),
        ],
        _ => [const ShimmerList(count: 5)],
      },
    );
  }
}
