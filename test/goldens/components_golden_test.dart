import 'package:alchemist/alchemist.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_symbols_icons/symbols.dart';

Widget _surface(Widget child, {double width = 360}) => ColoredBox(
  color: AppColors.canvas,
  child: Padding(
    padding: const EdgeInsets.all(AppSpacing.md),
    child: SizedBox(width: width, child: child),
  ),
);

final _waktu = DateTime(2024, 10, 28, 9, 45);

void main() {
  group('Golden komponen design system', () {
    goldenTest(
      'SaldoCard',
      fileName: 'saldo_card',
      builder: () => GoldenTestGroup(
        children: [
          GoldenTestScenario(
            name: 'utama',
            child: _surface(
              SaldoCard(
                title: 'Tabungan Siswa Utama',
                nomor: '0075849201',
                saldo: 1485000,
                onToggleHidden: () {},
                primaryActionLabel: 'Setor di Kasir',
                onPrimaryAction: () {},
                onDetail: () {},
              ),
            ),
          ),
          GoldenTestScenario(
            name: 'disembunyikan',
            child: _surface(
              SaldoCard(
                title: 'Tabungan Siswa Utama',
                nomor: '0075849201',
                saldo: 1485000,
                hidden: true,
                onToggleHidden: () {},
              ),
            ),
          ),
          GoldenTestScenario(
            name: 'sekunder',
            child: _surface(
              const SaldoCard(
                title: 'Tabungan Pendidikan',
                nomor: '20075849201',
                saldo: 650000,
                saldoLabel: 'Saldo Terkunci Aman',
                badge: 'SPP & Ujian',
                chips: ['SPP Nov Tersedia'],
                variant: SaldoCardVariant.soft,
                jenis: JenisRekening.berjangka,
              ),
            ),
          ),
        ],
      ),
    );

    goldenTest(
      'PinDots',
      fileName: 'pin_dots',
      builder: () => GoldenTestGroup(
        children: [
          for (final n in [0, 3, 6])
            GoldenTestScenario(
              name: '$n terisi',
              child: _surface(PinDots(filled: n), width: 200),
            ),
          GoldenTestScenario(
            name: 'error',
            child: _surface(const PinDots(filled: 0, error: true), width: 200),
          ),
        ],
      ),
    );

    goldenTest(
      'NumericKeypad',
      fileName: 'numeric_keypad',
      builder: () => GoldenTestGroup(
        children: [
          GoldenTestScenario(
            name: 'PIN + biometrik',
            child: _surface(NumericKeypad(onDigit: (_) {}, onBackspace: () {}, onBiometric: () {})),
          ),
          GoldenTestScenario(
            name: 'nominal (00)',
            child: _surface(
              NumericKeypad(onDigit: (_) {}, onBackspace: () {}, showLetters: false, extraKey: '00'),
            ),
          ),
        ],
      ),
    );

    goldenTest(
      'TransactionTile',
      fileName: 'transaction_tile',
      builder: () => GoldenTestGroup(
        children: [
          GoldenTestScenario(
            name: 'keluar QRIS',
            child: _surface(
              TransactionTile(
                transaksi: Transaksi(
                  id: '1',
                  rekeningId: 'r',
                  judul: 'Kantin Bu Sri',
                  keterangan: 'Makan siang nasi rames',
                  waktu: _waktu,
                  nominal: 15000,
                  arah: ArahTransaksi.keluar,
                  kategori: KategoriTransaksi.qris,
                  referensi: 'TRX',
                  label: 'QRIS',
                  ikon: 'restaurant',
                ),
              ),
            ),
          ),
          GoldenTestScenario(
            name: 'masuk transfer',
            child: _surface(
              TransactionTile(
                transaksi: Transaksi(
                  id: '2',
                  rekeningId: 'r',
                  judul: 'Bima Arya',
                  keterangan: 'Uang kas panitia LKS RPL',
                  waktu: _waktu,
                  nominal: 50000,
                  arah: ArahTransaksi.masuk,
                  kategori: KategoriTransaksi.transfer,
                  referensi: 'TRX',
                  label: 'Transfer',
                ),
              ),
            ),
          ),
          GoldenTestScenario(
            name: 'SPP terverifikasi',
            child: _surface(
              TransactionTile(
                transaksi: Transaksi(
                  id: '3',
                  rekeningId: 'r',
                  judul: 'Autodebet SPP Oktober',
                  keterangan: 'Iuran Komite SMKN 2',
                  waktu: _waktu,
                  nominal: 150000,
                  arah: ArahTransaksi.keluar,
                  kategori: KategoriTransaksi.kasir,
                  referensi: 'TRX',
                  label: 'Lunas',
                  status: StatusTransaksi.terverifikasi,
                  ikon: 'school',
                ),
              ),
            ),
          ),
        ],
      ),
    );

    goldenTest(
      'ProvitaBottomNav',
      fileName: 'bottom_nav',
      builder: () => GoldenTestGroup(
        children: [
          for (final i in [0, 2])
            GoldenTestScenario(
              name: 'tab $i aktif',
              child: SizedBox(
                width: 390,
                child: ProvitaBottomNav(
                  currentIndex: i,
                  onTap: (_) {},
                  onQrisTap: () {},
                  items: const [
                    ProvitaNavItem(icon: Symbols.account_balance, label: 'Beranda'),
                    ProvitaNavItem(icon: Symbols.receipt_long, label: 'Riwayat'),
                    ProvitaNavItem(icon: Symbols.notifications, label: 'Notifikasi', showDot: true),
                    ProvitaNavItem(icon: Symbols.person, label: 'Profil'),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  });
}
