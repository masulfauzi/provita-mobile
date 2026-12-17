import 'dart:async';

import 'package:flutter/widgets.dart';

/// Membangun ulang halaman tiap detik selama ada hitung mundur yang berjalan.
mixin CountdownTicker<T extends StatefulWidget> on State<T> {
  Timer? _ticker;

  void syncTicker({required bool aktif, VoidCallback? onTick}) {
    if (!aktif) {
      _ticker?.cancel();
      _ticker = null;
      return;
    }
    _ticker ??= Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {});
      onTick?.call();
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }
}
