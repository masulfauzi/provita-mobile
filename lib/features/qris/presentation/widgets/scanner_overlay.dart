import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Bingkai fokus pemindai: area gelap di luar kotak + sudut emerald.
class ScannerOverlay extends StatelessWidget {
  const ScannerOverlay({required this.window, super.key});
  final Rect window;

  @override
  Widget build(BuildContext context) => CustomPaint(size: Size.infinite, painter: _OverlayPainter(window));
}

class _OverlayPainter extends CustomPainter {
  _OverlayPainter(this.window);
  final Rect window;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(window, const Radius.circular(AppRadius.xl));
    final backdrop = Path()
      ..addRect(Offset.zero & size)
      ..addRRect(rrect)
      ..fillType = PathFillType.evenOdd;
    canvas.drawPath(backdrop, Paint()..color = AppColors.scannerBackdrop);

    const len = 32.0;
    final paint = Paint()
      ..color = AppColors.success
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final r = window;
    const c = AppRadius.xl;
    final corners = [
      Path()
        ..moveTo(r.left, r.top + len)
        ..lineTo(r.left, r.top + c)
        ..arcToPoint(Offset(r.left + c, r.top), radius: const Radius.circular(c))
        ..lineTo(r.left + len, r.top),
      Path()
        ..moveTo(r.right - len, r.top)
        ..lineTo(r.right - c, r.top)
        ..arcToPoint(Offset(r.right, r.top + c), radius: const Radius.circular(c))
        ..lineTo(r.right, r.top + len),
      Path()
        ..moveTo(r.right, r.bottom - len)
        ..lineTo(r.right, r.bottom - c)
        ..arcToPoint(Offset(r.right - c, r.bottom), radius: const Radius.circular(c))
        ..lineTo(r.right - len, r.bottom),
      Path()
        ..moveTo(r.left + len, r.bottom)
        ..lineTo(r.left + c, r.bottom)
        ..arcToPoint(Offset(r.left, r.bottom - c), radius: const Radius.circular(c))
        ..lineTo(r.left, r.bottom - len),
    ];
    for (final p in corners) {
      canvas.drawPath(p, paint);
    }
  }

  @override
  bool shouldRepaint(_OverlayPainter old) => old.window != window;
}
