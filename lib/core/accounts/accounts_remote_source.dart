import 'dart:convert';
import 'dart:typed_data';

import 'package:bank_provita/core/accounts/accounts_repository.dart';
import 'package:bank_provita/core/accounts/accounts_source.dart';
import 'package:bank_provita/core/dto/rekening_dto.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:dio/dio.dart';

/// Rekening & mutasi dari API nasabah (lihat docs/api-contract.md).
class AccountsRemoteSource implements AccountsSource {
  new(this.dio);
  final Dio dio;

  List<Map<String, dynamic>> _list(Response<dynamic> r) =>
      unwrapData<List<dynamic>>(r).cast<Map<String, dynamic>>();

  @override
  Future<List<Rekening>> getRekening() async {
    final res = await dio.get<dynamic>('/nasabah/rekening');
    return _list(res).map(rekeningFromJson).toList();
  }

  @override
  Future<MutasiPage> getMutasi(MutasiQuery q) async {
    final cari = q.cari.trim();
    final res = await dio.get<dynamic>(
      '/nasabah/rekening/${q.rekeningId}/mutasi',
      queryParameters: {
        ..._periode(q.periode),
        if (q.arah != null) 'jenis': q.arah!.name,
        if (q.kategori != null) 'kategori': q.kategori!.kode,
        if (cari.isNotEmpty) 'q': cari,
        'page': q.page,
        'per_page': q.perPage,
      },
    );
    return mutasiPageFromJson(jsonBody(res), rekeningId: q.rekeningId);
  }

  @override
  Future<List<Transaksi>> getTransaksiTerakhir(int limit) async {
    final res = await dio.get<dynamic>('/nasabah/mutasi/terakhir', queryParameters: {'limit': limit});
    return _list(res).map(transaksiFromJson).toList();
  }

  @override
  Future<RekeningKoran> unduhRekeningKoran(Rekening rekening, Periode periode) async {
    final res = await dio.get<List<int>>(
      '/nasabah/rekening/${rekening.id}/mutasi.pdf',
      queryParameters: _periode(periode),
      // `Accept: application/json` dari BaseOptions tetap dikirim agar error berformat JSON.
      options: Options(responseType: ResponseType.bytes, receiveTimeout: const Duration(seconds: 60)),
    );
    final bytes = Uint8List.fromList(res.data ?? const []);
    final tipe = res.headers.value(Headers.contentTypeHeader) ?? '';
    if (!tipe.startsWith('application/pdf') || !_isPdf(bytes)) {
      throw const FormatException('Respons bukan PDF');
    }
    return RekeningKoran(namaFile: namaFileKoran(rekening.nomor, periode), bytes: bytes);
  }

  static Map<String, String> _periode(Periode p) => {
    'dari': tanggalApi(p.dari),
    'sampai': tanggalApi(p.sampai),
  };

  static bool _isPdf(Uint8List bytes) =>
      bytes.length > 4 && ascii.decode(bytes.sublist(0, 5), allowInvalid: true) == '%PDF-';
}

/// Nama file dibuat sendiri (bukan dari header) agar selalu aman untuk disimpan.
String namaFileKoran(String nomor, Periode p) =>
    'rekening-koran-${nomor.replaceAll(RegExp('[^A-Za-z0-9]'), '')}-${tanggalApi(p.dari)}-${tanggalApi(p.sampai)}.pdf';
