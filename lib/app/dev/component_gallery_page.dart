import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Galeri semua komponen design system (pengganti Storybook, flavor dev).
class ComponentGalleryPage extends StatefulWidget {
  const ComponentGalleryPage({super.key});

  @override
  State<ComponentGalleryPage> createState() => _ComponentGalleryPageState();
}

class _ComponentGalleryPageState extends State<ComponentGalleryPage> {
  bool _hidden = false;
  String _pin = '';
  int _errorTick = 0;
  int _step = 1;
  int _nav = 0;

  static final _rekening = [
    const Rekening(
      id: '1',
      nomor: '0075849201',
      nama: 'Tabungan Siswa Utama',
      jenis: JenisRekening.reguler,
      saldo: 1485000,
      utama: true,
    ),
    const Rekening(
      id: '2',
      nomor: '20075849201',
      nama: 'Tabungan Pendidikan',
      jenis: JenisRekening.berjangka,
      saldo: 650000,
      label: 'SPP & Ujian',
      keterangan: 'SPP Nov Tersedia',
    ),
    const Rekening(
      id: '3',
      nomor: '3001203001',
      nama: 'Deposito 12 Bulan',
      jenis: JenisRekening.deposito,
      saldo: 25000000,
      label: 'Deposito',
    ),
  ];

  static final _tx = [
    Transaksi(
      id: 'a',
      rekeningId: '1',
      judul: 'Kantin Bu Sri',
      keterangan: 'Makan siang nasi rames',
      waktu: DateTime.now(),
      nominal: 15000,
      arah: ArahTransaksi.keluar,
      kategori: KategoriTransaksi.qris,
      referensi: 'TRX-QRS-1',
      label: 'QRIS',
      ikon: 'restaurant',
    ),
    Transaksi(
      id: 'b',
      rekeningId: '1',
      judul: 'Bima Arya',
      keterangan: 'Uang kas panitia LKS RPL',
      waktu: DateTime.now(),
      nominal: 50000,
      arah: ArahTransaksi.masuk,
      kategori: KategoriTransaksi.transfer,
      referensi: 'TRX-TRF-1',
      label: 'Transfer',
    ),
    Transaksi(
      id: 'c',
      rekeningId: '2',
      judul: 'Autodebet SPP Oktober',
      keterangan: 'Iuran Komite SMKN 2',
      waktu: DateTime.now(),
      nominal: 150000,
      arah: ArahTransaksi.keluar,
      kategori: KategoriTransaksi.kasir,
      referensi: 'TRX-KSR-1',
      label: 'Lunas',
      status: StatusTransaksi.terverifikasi,
      ikon: 'school',
    ),
  ];

  Widget _section(String title, Widget child) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.lg),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: AppTypography.labelSm.copyWith(color: AppColors.primary, letterSpacing: 1),
        ),
        AppSpacing.gapSm,
        child,
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Galeri Komponen')),
      bottomNavigationBar: ProvitaBottomNav(
        currentIndex: _nav,
        onTap: (i) => setState(() => _nav = i),
        onQrisTap: () {},
        items: const [
          ProvitaNavItem(icon: Symbols.account_balance, label: 'Beranda'),
          ProvitaNavItem(icon: Symbols.receipt_long, label: 'Riwayat'),
          ProvitaNavItem(icon: Symbols.notifications, label: 'Notifikasi', showDot: true),
          ProvitaNavItem(icon: Symbols.person, label: 'Profil'),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        children: [
          Padding(
            padding: AppSpacing.screen,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _section(
                  'Warna',
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      for (final c in [
                        AppColors.primary,
                        AppColors.primaryHover,
                        AppColors.primaryContainer,
                        AppColors.primarySoftStrong,
                        AppColors.aksen,
                        AppColors.successInk,
                        AppColors.warningInk,
                        AppColors.dangerInk,
                        AppColors.unguInk,
                        AppColors.ink,
                        AppColors.muted,
                        AppColors.subtle,
                        AppColors.hairline,
                        AppColors.canvas,
                      ])
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: c,
                            borderRadius: AppRadius.brMd,
                            border: AppShadows.cardBorder,
                          ),
                        ),
                    ],
                  ),
                ),
                _section(
                  'Tipografi',
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Rp 1.485.000', style: AppTypography.balance),
                      Text('Headline Medium', style: AppTypography.headlineMd),
                      Text('Headline Small', style: AppTypography.headlineSm),
                      Text('Title Medium', style: AppTypography.titleMd),
                      Text('Body Medium – teks isi', style: AppTypography.bodyMd),
                      Text('Body Small – metadata', style: AppTypography.bodySm),
                      Text('Label Medium', style: AppTypography.labelMd),
                      Text('LABEL SMALL', style: AppTypography.labelSm),
                    ],
                  ),
                ),
                _section(
                  'SaldoCard',
                  Column(
                    children: [
                      SaldoCard(
                        title: 'Tabungan Siswa Utama',
                        nomor: '0075849201',
                        saldo: 1485000,
                        hidden: _hidden,
                        onToggleHidden: () => setState(() => _hidden = !_hidden),
                        primaryActionLabel: 'Setor di Kasir',
                        onPrimaryAction: () {},
                        onDetail: () {},
                      ),
                      AppSpacing.gapMd,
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
                      AppSpacing.gapMd,
                      const SaldoCard(
                        title: 'Deposito Pelajar',
                        nomor: '30075849201',
                        saldo: 2000000,
                        variant: SaldoCardVariant.soft,
                        jenis: JenisRekening.deposito,
                      ),
                    ],
                  ),
                ),
                _section(
                  'StatusBadge',
                  const Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      StatusBadge(label: 'Aktif', dot: true),
                      StatusBadge(label: 'Jatuh tempo', tone: BadgeTone.warning, dot: true),
                      StatusBadge(label: 'Diblokir', tone: BadgeTone.danger, dot: true),
                      StatusBadge(label: 'Info', tone: BadgeTone.info),
                      StatusBadge(label: 'Ditutup', tone: BadgeTone.neutral),
                      StatusBadge(label: 'Utama', tone: BadgeTone.brand),
                    ],
                  ),
                ),
                _section(
                  'MessageBanner',
                  const Column(
                    children: [
                      MessageBanner(
                        message: 'PIN salah',
                        detail: 'Sisa 2 percobaan.',
                        tone: BannerTone.error,
                      ),
                      AppSpacing.gapSm,
                      MessageBanner(message: 'Data diperbarui setiap 5 menit.'),
                      AppSpacing.gapSm,
                      MessageBanner(message: 'PIN berhasil diubah', tone: BannerTone.success),
                      AppSpacing.gapSm,
                      MessageBanner(message: 'Deposito jatuh tempo 12 hari lagi', tone: BannerTone.warning),
                      AppSpacing.gapSm,
                      SecurityTip(message: 'Jangan berikan PIN kepada siapa pun.'),
                      AppSpacing.gapSm,
                      EncryptedBadge(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _section(
            '  AccountCarousel',
            AccountCarousel(accounts: _rekening, onDetail: (_) {}, onDeposit: (_) {}),
          ),
          Padding(
            padding: AppSpacing.screen,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _section(
                  'Tombol',
                  Column(
                    children: [
                      PrimaryButton(
                        label: 'Lanjut ke Konfirmasi',
                        trailingIcon: Symbols.arrow_forward,
                        onPressed: () {},
                      ),
                      AppSpacing.gapSm,
                      const PrimaryButton(label: 'Memproses', onPressed: null, loading: true),
                      AppSpacing.gapSm,
                      SecondaryButton(label: 'Ubah Nominal', onPressed: () {}),
                      AppSpacing.gapSm,
                      const SecondaryButton(label: 'Nonaktif', onPressed: null),
                    ],
                  ),
                ),
                _section(
                  'QuickActionGrid',
                  ProvitaCard(
                    child: QuickActionGrid(
                      items: [
                        QuickActionItem(
                          icon: Symbols.qr_code_scanner,
                          label: 'Scan QRIS',
                          sublabel: '& Toko',
                          badge: 'Kantin',
                          onTap: () {},
                        ),
                        QuickActionItem(
                          icon: Symbols.qr_code_2,
                          label: 'QR Saya',
                          sublabel: 'Terima',
                          onTap: () {},
                        ),
                        QuickActionItem(
                          icon: Symbols.send_money,
                          label: 'Transfer',
                          onTap: () {},
                          comingSoon: true,
                        ),
                        QuickActionItem(icon: Symbols.receipt_long, label: 'Mutasi', onTap: () {}),
                      ],
                    ),
                  ),
                ),
                _section(
                  'PinDots & NumericKeypad',
                  Column(
                    children: [
                      PinDots(
                        filled: _pin.length,
                        error: _errorTick > 0 && _pin.isEmpty,
                        errorTick: _errorTick,
                      ),
                      AppSpacing.gapMd,
                      NumericKeypad(
                        onDigit: (d) => setState(() {
                          _pin += d;
                          if (_pin.length == 6) {
                            _pin = '';
                            _errorTick++;
                          }
                        }),
                        onBackspace: () =>
                            setState(() => _pin = _pin.isEmpty ? '' : _pin.substring(0, _pin.length - 1)),
                        onBiometric: () {},
                      ),
                    ],
                  ),
                ),
                _section(
                  'TransactionTile',
                  ProvitaCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        const TransactionGroupHeader(title: 'Hari ini', trailing: '28 Okt 2024'),
                        for (final t in _tx) TransactionTile(transaksi: t, onTap: () {}),
                      ],
                    ),
                  ),
                ),
                _section(
                  'StepIndicator',
                  Column(
                    children: [
                      StepIndicator(steps: const ['Nominal', 'Review', 'PIN', 'Struk'], current: _step),
                      Slider(
                        value: _step.toDouble(),
                        max: 3,
                        divisions: 3,
                        onChanged: (v) => setState(() => _step = v.round()),
                      ),
                    ],
                  ),
                ),
                _section(
                  'StatusBadge & SectionHeader',
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: [
                          StatusBadge(label: 'Berhasil'),
                          StatusBadge(label: 'Diproses', tone: BadgeTone.warning),
                          StatusBadge(label: 'Gagal', tone: BadgeTone.danger),
                          StatusBadge(label: 'Kasir SMKN 2', tone: BadgeTone.info),
                          StatusBadge(label: 'Utama', tone: BadgeTone.brand),
                          StatusBadge(label: 'Akses Cepat', tone: BadgeTone.neutral),
                        ],
                      ),
                      AppSpacing.gapMd,
                      SectionHeader(title: 'Transaksi Terakhir', onAction: () {}),
                    ],
                  ),
                ),
                _section(
                  'Bottom sheet',
                  SecondaryButton(
                    label: 'Buka ProvitaBottomSheet',
                    onPressed: () => showProvitaBottomSheet<void>(
                      context: context,
                      title: 'Contoh Bottom Sheet',
                      builder: (context) =>
                          const Text('Handle 36×4, radius atas 24, scrim 45%.', style: AppTypography.bodyMd),
                    ),
                  ),
                ),
                _section('ShimmerLoading', const ShimmerList(count: 2)),
                _section(
                  'EmptyState',
                  ProvitaCard(
                    child: EmptyState(
                      title: 'Belum Ada Transaksi',
                      message: 'Tidak ada catatan transaksi pada filter ini.',
                      actionLabel: 'Reset Filter',
                      onAction: () {},
                    ),
                  ),
                ),
                _section(
                  'ErrorState',
                  ProvitaCard(
                    child: ErrorState(error: const Failure.network(), onRetry: () {}),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
