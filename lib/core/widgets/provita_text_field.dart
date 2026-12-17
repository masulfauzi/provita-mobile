import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Label di atas isian (design.md §5.2), dengan hint dan error di bawahnya.
class LabeledField extends StatelessWidget {
  const new({required this.label, required this.child, this.error, this.hint, super.key});

  final String label;
  final Widget child;

  /// Untuk isian non-teks; [ProvitaTextField] menampilkan error-nya sendiri.
  final String? error;
  final String? hint;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      ExcludeSemantics(child: Text(label, style: AppTypography.labelMd)),
      const SizedBox(height: 6),
      child,
      if (error != null) ...[
        const SizedBox(height: 6),
        Text(error!, style: AppTypography.bodySm.copyWith(color: AppColors.dangerInk)),
      ] else if (hint != null) ...[
        const SizedBox(height: 6),
        Text(hint!, style: AppTypography.bodySm),
      ],
    ],
  );
}

/// Isian teks standar. [password] menyembunyikan isi dan menambah tombol mata.
class ProvitaTextField extends StatefulWidget {
  const new({
    required this.label,
    required this.controller,
    this.fieldKey,
    this.error,
    this.hint,
    this.placeholder,
    this.password = false,
    this.enabled = true,
    this.keyboardType,
    this.inputFormatters,
    this.textInputAction = TextInputAction.next,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHints,
    this.onChanged,
    this.onSubmitted,
    super.key,
  });

  /// Isian No. HP: `08…`, `62…`, atau `+62 …`.
  factory hp({
    required String label,
    required TextEditingController controller,
    Key? fieldKey,
    String? error,
    String? hint,
    bool enabled = true,
    TextInputAction textInputAction = TextInputAction.next,
    Iterable<String>? autofillHints,
    ValueChanged<String>? onChanged,
  }) => ProvitaTextField(
    label: label,
    controller: controller,
    fieldKey: fieldKey,
    error: error,
    hint: hint,
    enabled: enabled,
    placeholder: '08xxxxxxxxxx',
    keyboardType: TextInputType.phone,
    inputFormatters: [
      FilteringTextInputFormatter.allow(RegExp(r'[\d+\-\s]')),
      LengthLimitingTextInputFormatter(20),
    ],
    textInputAction: textInputAction,
    autofillHints: autofillHints,
    onChanged: onChanged,
  );

  final String label;
  final TextEditingController controller;

  /// Key untuk `TextField` di dalamnya (dipakai test).
  final Key? fieldKey;
  final String? error;
  final String? hint;
  final String? placeholder;
  final bool password;
  final bool enabled;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction textInputAction;
  final TextCapitalization textCapitalization;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  State<ProvitaTextField> createState() => _ProvitaTextFieldState();
}

class _ProvitaTextFieldState extends State<ProvitaTextField> {
  bool _tampil = false;

  @override
  Widget build(BuildContext context) {
    final w = widget;
    return LabeledField(
      label: w.label,
      child: Semantics(
        label: w.label,
        child: TextField(
          key: w.fieldKey,
          controller: w.controller,
          enabled: w.enabled,
          obscureText: w.password && !_tampil,
          enableSuggestions: !w.password,
          autocorrect: false,
          keyboardType: w.password ? TextInputType.visiblePassword : w.keyboardType,
          inputFormatters: w.inputFormatters,
          textInputAction: w.textInputAction,
          textCapitalization: w.textCapitalization,
          autofillHints: w.autofillHints,
          onChanged: w.onChanged,
          onSubmitted: w.onSubmitted,
          style: AppTypography.bodyLg,
          decoration: InputDecoration(
            hintText: w.placeholder,
            helperText: w.hint,
            helperMaxLines: 3,
            errorText: w.error,
            errorMaxLines: 3,
            suffixIcon: w.password
                ? IconButton(
                    tooltip: _tampil ? 'Sembunyikan password' : 'Tampilkan password',
                    icon: Icon(_tampil ? Symbols.visibility_off : Symbols.visibility, color: AppColors.muted),
                    onPressed: () => setState(() => _tampil = !_tampil),
                  )
                : null,
          ),
        ),
      ),
    );
  }
}

/// Daftar syarat password yang tercentang saat terpenuhi (design.md §5.12).
class SyaratPassword extends StatelessWidget {
  const new({required this.syarat, super.key});
  final Map<String, bool> syarat;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (final MapEntry(key: teks, value: ok) in syarat.entries)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.xs),
          child: Row(
            children: [
              Icon(
                ok ? Symbols.check_circle : Symbols.circle,
                size: 16,
                fill: ok ? 1 : 0,
                color: ok ? AppColors.successInk : AppColors.muted,
                semanticLabel: ok ? 'Terpenuhi' : 'Belum terpenuhi',
              ),
              AppSpacing.gapSm,
              Expanded(child: Text(teks, style: AppTypography.bodySm)),
            ],
          ),
        ),
    ],
  );
}
