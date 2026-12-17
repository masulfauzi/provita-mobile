import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Merender widget di balik [key] (RepaintBoundary) menjadi PNG.
Future<Uint8List?> captureBoundary(GlobalKey key, {double pixelRatio = 3}) async {
  final boundary = key.currentContext?.findRenderObject();
  if (boundary is! RenderRepaintBoundary) return null;
  final image = await boundary.toImage(pixelRatio: pixelRatio);
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  return data?.buffer.asUint8List();
}

Future<void> shareQr(GlobalKey key, String text) async {
  final bytes = await captureBoundary(key);
  if (bytes == null) throw StateError('Gagal membuat gambar QR');
  final dir = await getTemporaryDirectory();
  final file = File('${dir.path}/qr_saya_bank_provita.png');
  await file.writeAsBytes(bytes);
  await SharePlus.instance.share(
    ShareParams(
      files: [XFile(file.path)],
      text: text,
      // Menyimpan ke Foto di iOS butuh teks izin galeri yang sengaja tidak ada di Info.plist.
      excludedCupertinoActivities: const [CupertinoActivityType.saveToCameraRoll],
    ),
  );
}
