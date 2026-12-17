import 'dart:io';

import 'package:bank_provita/core/files/private_files.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

final fileSaverProvider = Provider<FileSaver>((ref) => DeviceFileSaver(ref.watch(privateFilesProvider)));

/// Menyimpan atau membagikan file atas permintaan pengguna.
abstract interface class FileSaver {
  /// Android punya dialog simpan sendiri; di iOS "Simpan ke File" ada di menu bagikan.
  bool get bisaSimpan;

  /// `false` bila pengguna membatalkan.
  Future<bool> simpanPdf(String nama, Uint8List bytes);
  Future<void> bagikanPdf(String nama, Uint8List bytes);
}

class DeviceFileSaver implements FileSaver {
  const new(this._files);
  final PrivateFiles _files;

  static const _channel = MethodChannel('bank_provita/files');

  @override
  bool get bisaSimpan => Platform.isAndroid;

  /// Storage Access Framework: pengguna memilih lokasi, tanpa izin penyimpanan.
  @override
  Future<bool> simpanPdf(String nama, Uint8List bytes) async =>
      await _channel.invokeMethod<bool>('simpanPdf', {'nama': nama, 'bytes': bytes}) ?? false;

  @override
  Future<void> bagikanPdf(String nama, Uint8List bytes) async {
    final file = await _files.write(nama, bytes);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf')],
        subject: 'Rekening koran',
      ),
    );
  }
}
