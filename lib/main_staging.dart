import 'package:bank_provita/app/bootstrap.dart';
import 'package:bank_provita/app/env.dart';

Future<void> main() => bootstrap(Env.fromEnvironment('staging'));
