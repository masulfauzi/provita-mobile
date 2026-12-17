import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Membuka halaman kebijakan privasi di browser.
Future<void> bukaKebijakanPrivasi(BuildContext context, String url) async {
  final messenger = ScaffoldMessenger.of(context);
  var terbuka = false;
  try {
    terbuka = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  } on Exception {
    // Ditangani di bawah, sama seperti perangkat tanpa browser.
  }
  if (!terbuka) {
    messenger.showSnackBar(SnackBar(content: Text('Tidak bisa membuka browser. Alamatnya: $url')));
  }
}
