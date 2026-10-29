import 'package:flutter_riverpod/flutter_riverpod.dart';

enum FeatureState { enabled, comingSoon, disabled }

/// Saklar fitur. Fitur yang belum didukung backend bisa dimatikan
/// atau ditampilkan sebagai "Segera Hadir" tanpa menyentuh fitur lain.
class FeatureFlags {
  const new({
    this.loans = FeatureState.comingSoon,
    this.qris = FeatureState.enabled,
    this.transfer = FeatureState.comingSoon,
    this.pinjamAlat = FeatureState.comingSoon,
    this.eKoran = FeatureState.comingSoon,
  });

  final FeatureState loans;
  final FeatureState qris;
  final FeatureState transfer;
  final FeatureState pinjamAlat;
  final FeatureState eKoran;
}

final featureFlagsProvider = Provider<FeatureFlags>((ref) => const FeatureFlags());
