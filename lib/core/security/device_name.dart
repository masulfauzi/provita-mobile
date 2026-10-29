import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Nama perangkat ini, mis. "Samsung SM-A546E" / "iPhone15,2".
Future<String> readDeviceName() async {
  final info = DeviceInfoPlugin();
  try {
    if (Platform.isAndroid) {
      final a = await info.androidInfo;
      return '${a.manufacturer} ${a.model}';
    }
    if (Platform.isIOS) {
      final i = await info.iosInfo;
      return i.isPhysicalDevice ? i.utsname.machine : '${i.name} (Simulator)';
    }
  } on Object {
    // Platform tanpa plugin (test).
  }
  return 'Perangkat';
}

final currentDeviceNameProvider = FutureProvider<String>((ref) => readDeviceName());
