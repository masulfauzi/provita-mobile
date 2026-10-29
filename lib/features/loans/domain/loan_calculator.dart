/// Hasil simulasi cicilan bulanan.
class SimulasiCicilan {
  const SimulasiCicilan({required this.pokokPerBulan, required this.jasaPerBulan, required this.tenorBulan});

  final int pokokPerBulan;
  final int jasaPerBulan;
  final int tenorBulan;

  int get angsuran => pokokPerBulan + jasaPerBulan;
  int get totalJasa => jasaPerBulan * tenorBulan;
  int get totalBayar => angsuran * tenorBulan;
}

/// Angsuran = plafon / tenor (pokok) + plafon × jasa% / 12 (jasa flat).
/// Contoh: Rp 12 jt, 12 bulan, jasa 5%/tahun → Rp 1.000.000 + Rp 50.000.
SimulasiCicilan hitungCicilan({
  required int plafon,
  required int tenorBulan,
  required double jasaPersenPerTahun,
}) {
  if (plafon <= 0 || tenorBulan <= 0) {
    return SimulasiCicilan(pokokPerBulan: 0, jasaPerBulan: 0, tenorBulan: tenorBulan);
  }
  return SimulasiCicilan(
    pokokPerBulan: (plafon / tenorBulan).round(),
    jasaPerBulan: (plafon * jasaPersenPerTahun / 100 / 12).round(),
    tenorBulan: tenorBulan,
  );
}
