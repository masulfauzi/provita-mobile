import 'package:bank_provita/app/env.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Di-override di `bootstrap()` dengan env flavor yang sedang berjalan.
final envProvider = Provider<Env>(
  (ref) => throw UnimplementedError('envProvider harus di-override di bootstrap'),
);
