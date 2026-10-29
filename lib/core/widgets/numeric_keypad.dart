import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Keypad numerik 3×4, sel 64 px, sub-huruf, tombol biometrik & hapus, haptic.
class NumericKeypad extends StatelessWidget {
  const new({
    required this.onDigit,
    required this.onBackspace,
    this.onBiometric,
    this.showLetters = true,
    this.extraKey,
    this.enabled = true,
    super.key,
  });

  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;

  /// Bila diisi, tombol kiri bawah menjadi biometrik.
  final VoidCallback? onBiometric;
  final bool showLetters;

  /// Teks tombol kiri bawah bila tidak ada biometrik (mis. "00" untuk nominal).
  final String? extraKey;
  final bool enabled;

  static const _letters = {
    '2': 'ABC',
    '3': 'DEF',
    '4': 'GHI',
    '5': 'JKL',
    '6': 'MNO',
    '7': 'PQRS',
    '8': 'TUV',
    '9': 'WXYZ',
  };

  @override
  Widget build(BuildContext context) {
    Widget digit(String d) => _KeyCell(
      key: ValueKey('key-$d'),
      enabled: enabled,
      onTap: () => onDigit(d),
      semanticLabel: d,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(d, style: AppTypography.numericKeypad),
          if (showLetters)
            Text(
              _letters[d] ?? (d == '0' ? '+' : ' '),
              style: AppTypography.labelSm.copyWith(color: AppColors.slate400, fontSize: 9, height: 1),
            ),
        ],
      ),
    );

    Widget leftBottom;
    if (onBiometric != null) {
      leftBottom = _KeyCell(
        key: const ValueKey('key-biometric'),
        enabled: enabled,
        onTap: onBiometric!,
        semanticLabel: 'Biometrik',
        filled: false,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Symbols.fingerprint, color: AppColors.deepTeal),
            Text('Biometrik', style: AppTypography.labelSm.copyWith(fontSize: 9)),
          ],
        ),
      );
    } else if (extraKey != null) {
      leftBottom = digit(extraKey!);
    } else {
      leftBottom = const SizedBox.shrink();
    }

    final rows = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final row in rows) _row([for (final d in row) digit(d)]),
        _row([
          leftBottom,
          digit('0'),
          _KeyCell(
            key: const ValueKey('key-backspace'),
            enabled: enabled,
            onTap: onBackspace,
            semanticLabel: 'Hapus',
            filled: false,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Symbols.backspace, color: AppColors.slate600),
                if (showLetters) Text('Hapus', style: AppTypography.labelSm.copyWith(fontSize: 9)),
              ],
            ),
          ),
        ]),
      ],
    );
  }

  Widget _row(List<Widget> cells) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        for (final c in cells)
          Expanded(
            child: Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: c),
          ),
      ],
    ),
  );
}

class _KeyCell extends StatelessWidget {
  const new({
    required this.child,
    required this.onTap,
    required this.semanticLabel,
    required this.enabled,
    this.filled = true,
    super.key,
  });

  final Widget child;
  final VoidCallback onTap;
  final String semanticLabel;
  final bool enabled;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: filled ? AppColors.white : AppColors.transparent,
        borderRadius: AppRadius.brMd,
        child: InkWell(
          borderRadius: AppRadius.brMd,
          highlightColor: AppColors.slate100,
          splashColor: AppColors.slate100,
          onTap: enabled
              ? () {
                  HapticFeedback.lightImpact();
                  onTap();
                }
              : null,
          child: SizedBox(height: 64, child: Center(child: child)),
        ),
      ),
    );
  }
}
