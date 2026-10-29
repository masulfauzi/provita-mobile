import 'package:bank_provita/features/loans/domain/loan_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('angsuran = pokok + jasa flat (contoh template: 12 jt × 12 bln)', () {
    final sim = hitungCicilan(plafon: 12000000, tenorBulan: 12, jasaPersenPerTahun: 5);
    expect(sim.pokokPerBulan, 1000000);
    expect(sim.jasaPerBulan, 50000);
    expect(sim.angsuran, 1050000);
    expect(sim.totalBayar, 12600000);
  });

  test('input tidak valid menghasilkan nol', () {
    expect(hitungCicilan(plafon: 0, tenorBulan: 12, jasaPersenPerTahun: 5).angsuran, 0);
  });
}
