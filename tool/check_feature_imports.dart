// Memastikan aturan arsitektur modular dipatuhi:
// 1. File di lib/features/<a>/ tidak boleh meng-import lib/features/<b>/.
// 2. lib/features/ tidak boleh memakai warna/ukuran font langsung
//    (`Color(0x…)`, `TextStyle(fontSize: …)`); semua lewat core/theme.
//
// Jalankan: dart run tool/check_feature_imports.dart
import 'dart:io';

final _importRe = RegExp(r'''^\s*(?:import|export)\s+['"]package:bank_provita/features/([a-z_]+)/''');
final _relativeRe = RegExp(r'''^\s*(?:import|export)\s+['"]\.\./''');
final _rawColorRe = RegExp(r'Color\(0x');
final _rawFontRe = RegExp(r'TextStyle\([^)]*fontSize\s*:');

void main() {
  final featuresDir = Directory('lib/features');
  if (!featuresDir.existsSync()) {
    stderr.writeln('Jalankan dari root proyek.');
    exit(2);
  }
  final violations = <String>[];

  for (final entity in featuresDir.listSync(recursive: true)) {
    if (entity is! File || !entity.path.endsWith('.dart')) continue;
    if (entity.path.endsWith('.g.dart') || entity.path.endsWith('.freezed.dart')) continue;

    final relative = entity.path.replaceFirst('lib/features/', '');
    final feature = relative.split(Platform.pathSeparator).first;
    final lines = entity.readAsLinesSync();

    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      final location = '${entity.path}:${i + 1}';

      final match = _importRe.firstMatch(line);
      if (match != null && match.group(1) != feature) {
        violations.add('$location  fitur "$feature" meng-import fitur "${match.group(1)}"');
      }
      if (_relativeRe.hasMatch(line)) {
        violations.add('$location  import relatif "../"; gunakan import package:bank_provita/...');
      }
      if (_rawColorRe.hasMatch(line)) violations.add('$location  Color(0x…) langsung; pakai AppColors');
      if (_rawFontRe.hasMatch(line)) {
        violations.add('$location  TextStyle(fontSize: …) langsung; pakai AppTypography');
      }
    }
  }

  if (violations.isEmpty) {
    stdout.writeln('✓ Aturan arsitektur fitur dipatuhi.');
    return;
  }
  stderr
    ..writeln('✗ Ditemukan ${violations.length} pelanggaran aturan arsitektur:')
    ..writeln(violations.map((v) => '  - $v').join('\n'));
  exit(1);
}
