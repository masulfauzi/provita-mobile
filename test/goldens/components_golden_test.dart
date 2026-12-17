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
                title: 'Tabungan Pelajar',
                nomor: '0075849201',
                saldoSen: 148500000,
                onToggleHidden: () {},
                primaryActionLabel: 'Cara Setor',
                onPrimaryAction: () {},
                onDetail: () {},
              ),
            ),
          ),
          GoldenTestScenario(
            name: 'disembunyikan',
            child: _surface(
              SaldoCard(
                title: 'Tabungan Pelajar',
                nomor: '0075849201',
                saldoSen: 148500000,
                hidden: true,
                onToggleHidden: () {},
              ),
            ),
          ),
          GoldenTestScenario(
            name: 'sekunder',
            child: _surface(
              const SaldoCard(
                title: 'Tabungan Berjangka',
                nomor: '20075849201',
                saldoSen: 65000050,
                badge: 'Jatuh tempo',
                chips: ['Bunga 3,5% p.a.'],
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
          for (final (nama, kategori, arah, keterangan) in [
            ('setoran', KategoriTransaksi.setoranTunai, ArahTransaksi.masuk, 'Setoran tunai'),
            ('penarikan', KategoriTransaksi.penarikanTunai, ArahTransaksi.keluar, 'Penarikan tunai'),
            ('pindah buku', KategoriTransaksi.pindahBuku, ArahTransaksi.keluar, 'Autodebet tabungan wisata'),
            ('tanpa keterangan', KategoriTransaksi.bunga, ArahTransaksi.masuk, ''),
            ('kategori baru', KategoriTransaksi.lainnya, ArahTransaksi.keluar, 'Transaksi lain'),
          ])
            GoldenTestScenario(
              name: nama,
              child: _surface(
                TransactionTile(
                  transaksi: Transaksi(
                    id: nama,
                    rekeningId: 'r',
                    keterangan: keterangan,
                    waktu: _waktu,
                    nominalSen: 15000050,
                    saldoSetelahSen: 148500000,
                    arah: arah,
                    kategori: kategori,
                    referensi: 'REF',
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
          GoldenTestScenario(
            name: 'rilis pertama',
            child: SizedBox(
              width: 390,
              child: ProvitaBottomNav(
                currentIndex: 1,
                onTap: (_) {},
                items: const [
                  ProvitaNavItem(icon: Symbols.account_balance, label: 'Beranda'),
                  ProvitaNavItem(icon: Symbols.receipt_long, label: 'Mutasi'),
                  ProvitaNavItem(icon: Symbols.person, label: 'Profil'),
                ],
              ),
            ),
          ),
          for (final i in [0, 2])
            GoldenTestScenario(
              name: 'simulasi QRIS, tab $i aktif',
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
