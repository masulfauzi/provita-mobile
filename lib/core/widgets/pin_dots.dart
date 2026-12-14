import 'dart:math' as math;

import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// 6 titik PIN 14 px. Terisi → `primary` dengan animasi pegas.
/// [error] → merah + getar horizontal (ubah [errorTick] untuk memicu ulang).
class PinDots extends StatefulWidget {
  const new({required this.filled, this.length = 6, this.error = false, this.errorTick = 0, super.key});

  final int filled;
  final int length;
  final bool error;
  final int errorTick;

  @override
  State<PinDots> createState() => _PinDotsState();
}

class _PinDotsState extends State<PinDots> with SingleTickerProviderStateMixin {
  late final AnimationController _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
  );

  @override
  void didUpdateWidget(PinDots old) {
    super.didUpdateWidget(old);
    if (widget.error && widget.errorTick != old.errorTick) {
      HapticFeedback.heavyImpact();
      _shake.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _shake.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'PIN terisi ${widget.filled} dari ${widget.length} digit',
      child: AnimatedBuilder(
        animation: _shake,
        builder: (context, child) {
          final t = _shake.value;
          final dx = math.sin(t * math.pi * 6) * 10 * (1 - t);
          return Transform.translate(offset: Offset(dx, 0), child: child);
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < widget.length; i++)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7),
                child: _Dot(filled: i < widget.filled, error: widget.error),
              ),
          ],
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const new({required this.filled, required this.error});
  final bool filled;
  final bool error;

  @override
  Widget build(BuildContext context) {
    final color = error
        ? AppColors.dangerInk
        : filled
        ? AppColors.primary
        : AppColors.outline;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1, end: filled ? 1 : 0.85),
      duration: const Duration(milliseconds: 260),
      curve: Curves.elasticOut,
      builder: (context, scale, child) => Transform.scale(scale: scale, child: child),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        width: 14,
        height: 14,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}
