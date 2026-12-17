import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/saldo_card.dart';
import 'package:flutter/material.dart';

/// Carousel kartu untuk banyak rekening per nasabah, dengan indikator halaman.
class AccountCarousel extends StatefulWidget {
  const new({
    required this.accounts,
    this.hidden = false,
    this.onToggleHidden,
    this.onDetail,
    this.onDeposit,
    this.height = 276,
    super.key,
  });

  final List<Rekening> accounts;
  final bool hidden;
  final VoidCallback? onToggleHidden;
  final ValueChanged<Rekening>? onDetail;
  final ValueChanged<Rekening>? onDeposit;
  final double height;

  @override
  State<AccountCarousel> createState() => _AccountCarouselState();
}

class _AccountCarouselState extends State<AccountCarousel> {
  final _controller = PageController(viewportFraction: 0.9);
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accounts = widget.accounts;
    return Column(
      children: [
        SizedBox(
          height: widget.height,
          child: PageView.builder(
            controller: _controller,
            padEnds: false,
            itemCount: accounts.length,
            onPageChanged: (i) => setState(() => _page = i),
            itemBuilder: (context, i) {
              final rek = accounts[i];
              return Padding(
                padding: EdgeInsets.only(
                  left: i == 0 ? AppSpacing.md : AppSpacing.sm,
                  right: i == accounts.length - 1 ? AppSpacing.md : 0,
                  bottom: AppSpacing.md,
                ),
                child: SaldoCard(
                  title: rek.nama,
                  nomor: rek.nomor,
                  saldoSen: rek.saldoSen,
                  saldoLabel: rek.labelSaldo,
                  hidden: widget.hidden,
                  onToggleHidden: widget.onToggleHidden,
                  badge: rek.status == StatusRekening.aktif ? null : rek.status.label,
                  chips: [if (rek.sukuBunga != null) 'Bunga ${persen(rek.sukuBunga!)} p.a.'],
                  variant: rek.utama ? SaldoCardVariant.primary : SaldoCardVariant.soft,
                  jenis: rek.jenis,
                  primaryActionLabel: rek.aktif && widget.onDeposit != null ? 'Cara Setor' : null,
                  onPrimaryAction: widget.onDeposit == null ? null : () => widget.onDeposit!(rek),
                  onDetail: widget.onDetail == null ? null : () => widget.onDetail!(rek),
                ),
              );
            },
          ),
        ),
        if (accounts.length > 1) PageDots(count: accounts.length, index: _page),
      ],
    );
  }
}

/// Indikator halaman: titik aktif melebar.
class PageDots extends StatelessWidget {
  const new({required this.count, required this.index, super.key});
  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == index ? 28 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == index ? AppColors.primary : AppColors.outline,
              borderRadius: AppRadius.brFull,
            ),
          ),
      ],
    );
  }
}
