import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

final privateFilesProvider = Provider<PrivateFiles>((ref) => const PrivateFiles());

/// File sementara berisi data nasabah (PDF rekening koran). Dihapus saat sesi
/// berakhir atau terkunci, dan sebelum file baru dibuat.
class PrivateFiles {
  const new();

  static const _folder = 'rekening_koran';

  /// Salinan yang dibuat plugin share_plus di cache saat berbagi file.
  static const _folderShare = 'share_plus';

  Future<File> write(String nama, Uint8List bytes) async {
    await clear();
    final dir = Directory('${(await getTemporaryDirectory()).path}/$_folder');
    await dir.create(recursive: true);
    return await File('${dir.path}/$nama').writeAsBytes(bytes, flush: true);
  }

  Future<void> clear() async {
    try {
      final tmp = (await getTemporaryDirectory()).path;
      for (final nama in [_folder, _folderShare]) {
        final dir = Directory('$tmp/$nama');
        if (dir.existsSync()) await dir.delete(recursive: true);
      }
    } on Object {
      // Mis. file sedang dipakai aplikasi lain: dicoba lagi berikutnya.
    }
  }
}
