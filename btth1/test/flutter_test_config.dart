import 'dart:async';

import 'package:btth1/app/injection/injection_container.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  initInjection();
  await testMain();
}
