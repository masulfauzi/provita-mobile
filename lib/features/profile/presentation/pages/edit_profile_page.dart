import 'package:bank_provita/core/entities/data_pribadi.dart';
import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/forms/data_pribadi_form.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/profile/presentation/providers/profile_providers.dart';
import 'package:bank_provita/features/profile/presentation/widgets/form_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Melihat dan mengubah data pribadi. Nama, NIS, dan kelas hanya bisa diubah teller.
class EditProfilePage extends ConsumerStatefulWidget {
  const EditProfilePage({super.key});

  @override
  ConsumerState<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends ConsumerState<EditProfilePage> {
  final _form = DataPribadiController();
  bool _terisi = false;
  bool _loading = false;
  Failure? _failure;

  @override
  void initState() {
    super.initState();
    ref.listenManual(profilNasabahProvider, fireImmediately: true, (_, next) {
      final profil = next.value;
      if (profil == null || _terisi) return;
      _terisi = true;
      _form.isi(profil.data);
    });
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  Future<void> _simpan(ProfilNasabah profil) async {
    FocusScope.of(context).unfocus();
    if (!_form.periksa(wajibWali: profil.jenis == JenisNasabah.siswa)) return;
    setState(() {
      _loading = true;
      _failure = null;
    });
    final result = await ref.read(profileRepositoryProvider).simpanProfil(_form.data);
    if (!mounted) return;
    switch (result) {
      case Success():
        ref.invalidate(profilNasabahProvider);
        selesai(context, 'Data pribadi tersimpan.');
      case Err(:final failure):
        setState(() {
          _loading = false;
          _failure = failure;
        });
        _form.tampilkanError(failure.fieldErrors);
    }
  }

  @override
  Widget build(BuildContext context) {
    final profil = ref.watch(profilNasabahProvider);
    return FormScaffold(
      title: 'Data Pribadi',
      failure: _failure,
      children: switch (profil) {
        AsyncValue(:final value?) => [
          ProvitaCard(
            child: Column(
              children: [
                _Baris('Nama', value.nama),
                _Baris(value.jenis == JenisNasabah.siswa ? 'NIS' : 'No. nasabah', value.nis),
                if (value.kelas != null) _Baris('Kelas', value.kelas!),
                _Baris('Jenis nasabah', value.jenis.label),
                _Baris('No. HP login', value.noHp),
                AppSpacing.gapSm,
                SecondaryButton(label: 'Ganti No. HP', onPressed: () => context.push(AppRoutes.changePhone)),
              ],
            ),
          ),
          AppSpacing.gapSm,
          const Text(
            'Nama, NIS, atau kelas tidak sesuai? Minta teller memperbaikinya.',
            style: AppTypography.bodySm,
          ),
          AppSpacing.gapLg,
          DataPribadiForm(
            controller: _form,
            wajibWali: value.jenis == JenisNasabah.siswa,
            enabled: !_loading,
          ),
          PrimaryButton(
            key: const ValueKey('form-submit'),
            label: 'Simpan Perubahan',
            loading: _loading,
            onPressed: () => _simpan(value),
          ),
        ],
        AsyncError(:final error) => [
          ErrorState(error: error, onRetry: () => ref.invalidate(profilNasabahProvider)),
        ],
        _ => [const ShimmerList(count: 6)],
      },
    );
  }
}

class _Baris extends StatelessWidget {
  const _Baris(this.label, this.nilai);
  final String label;
  final String nilai;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
    child: Row(
      children: [
        Expanded(flex: 4, child: Text(label, style: AppTypography.bodySm)),
        Expanded(
          flex: 6,
          child: Text(nilai, textAlign: TextAlign.right, style: AppTypography.labelMd.tnum),
        ),
      ],
    ),
  );
}
