import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Carga las fuentes reales: la de prueba es más ancha y falsea las medidas.
Future<void> testExecutable(FutureOr<void> Function() pruebas) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  const fuentes = {
    'SpaceGrotesk': ['SpaceGrotesk-Medium', 'SpaceGrotesk-Bold'],
    'Inter': ['Inter-Regular', 'Inter-SemiBold'],
  };
  for (final MapEntry(key: familia, value: archivos) in fuentes.entries) {
    final cargador = FontLoader(familia);
    for (final archivo in archivos) {
      cargador.addFont(rootBundle.load('assets/fuentes/$archivo.ttf'));
    }
    await cargador.load();
  }
  await pruebas();
}
