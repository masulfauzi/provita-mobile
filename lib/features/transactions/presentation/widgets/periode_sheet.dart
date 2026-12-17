import 'package:bank_provita/core/accounts/periode.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Memilih periode mutasi: 3 bulan terakhir, satu bulan, atau rentang bebas
/// paling lama 3 bulan (batas server).
Future<Periode?> showPeriodeSheet(BuildContext context, Periode current) async {
  final hariIni = sekarangWib();
  final pilihan = [
    Periode.tigaBulanTerakhir(hariIni),
    for (var i = 0; i < 12; i++) Periode.bulan(DateTime(hariIni.year, hariIni.month - i), hariIni: hariIni),
  ];
  var bebas = false;
  final dipilih = await showProvitaBottomSheet<Periode>(
    context: context,
    title: 'Pilih Periode',
    builder: (context) => Column(
      children: [
        ListTile(
          key: const ValueKey('periode-bebas'),
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Symbols.date_range, color: AppColors.primary),
          title: const Text('Pilih tanggal sendiri'),
          subtitle: const Text('Paling lama 3 bulan'),
          onTap: () {
            bebas = true;
            Navigator.of(context).pop();
          },
        ),
        const Divider(),
        for (final p in pilihan)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(p.label),
            trailing: p == current ? const Icon(Symbols.check, color: AppColors.primary) : null,
            onTap: () => Navigator.of(context).pop(p),
          ),
      ],
    ),
  );
  if (!bebas) return dipilih;
  if (!context.mounted) return null;
  return await _pilihRentang(context, current, hariIni);
}

Future<Periode?> _pilihRentang(BuildContext context, Periode current, DateTime hariIni) async {
  final rentang = await showDateRangePicker(
    context: context,
    firstDate: DateTime(2000),
    lastDate: DateTime(hariIni.year, hariIni.month, hariIni.day),
    initialDateRange: DateTimeRange(start: current.dari, end: current.sampai),
    helpText: 'Periode mutasi (maks. 3 bulan)',
  );
  if (rentang == null || !context.mounted) return null;
  final periode = Periode(dari: rentang.start, sampai: rentang.end);
  if (!periode.melebihiBatas) return periode;
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Rentang tanggal maksimal 3 bulan. Pilih rentang yang lebih pendek.')),
  );
  return null;
}
