import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Membungkus layar sensitif (password, saldo, data pribadi). Di Android memasang `FLAG_SECURE`
/// sehingga screenshot & rekam layar diblokir. Di iOS konten disembunyikan
/// di app switcher oleh overlay di `AppDelegate`.
class SecureScreen extends StatefulWidget {
  const new({required this.child, super.key});
  final Widget child;

  static const _channel = MethodChannel('bank_provita/secure');
  static int _depth = 0;

  static bool get _supported => !kIsWeb && Platform.isAndroid;

  static Future<void> _enable() async {
    _depth++;
    if (_depth == 1 && _supported) await _invoke('enable');
  }

  static Future<void> _disable() async {
    _depth = _depth > 0 ? _depth - 1 : 0;
    if (_depth == 0 && _supported) await _invoke('disable');
  }

  static Future<void> _invoke(String method) async {
    try {
      await _channel.invokeMethod<void>(method);
    } on MissingPluginException {
      // Test / platform tanpa channel.
    }
  }

  @override
  State<SecureScreen> createState() => _SecureScreenState();
}

class _SecureScreenState extends State<SecureScreen> {
  @override
  void initState() {
    super.initState();
    SecureScreen._enable();
  }

  @override
  void dispose() {
    SecureScreen._disable();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
