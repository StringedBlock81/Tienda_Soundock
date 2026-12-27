import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tienda_soundock/compartido/selector_cantidad.dart';
import 'package:tienda_soundock/main.dart';

void main() {
  testWidgets('la barra inferior cambia de sección', (probador) async {
    await probador.pumpWidget(const AplicacionSoundock());
    await probador.pumpAndSettle();
    expect(find.text('Destacados'), findsOneWidget);

    await probador.tap(find.text('Perfil'));
    await probador.pumpAndSettle();
    expect(find.text('Mi perfil: Fase 3'), findsOneWidget);
  });

  testWidgets('la interfaz resiste pantallas angostas y letra grande', (
    probador,
  ) async {
    probador.view.physicalSize = const Size(360, 2400);
    probador.view.devicePixelRatio = 1;
    probador.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(probador.view.reset);
    addTearDown(probador.platformDispatcher.clearAllTestValues);

    await probador.pumpWidget(const AplicacionSoundock());
    await probador.pumpAndSettle();
    expect(probador.takeException(), isNull);
  });

  testWidgets('el selector respeta los límites de cantidad', (probador) async {
    final cambios = <int>[];
    await probador.pumpWidget(
      MaterialApp(
        home: Material(
          child: SelectorCantidad(
            cantidad: 1,
            maximo: 1,
            alCambiar: cambios.add,
          ),
        ),
      ),
    );
    await probador.tap(find.byTooltip('Agregar uno'));
    await probador.tap(find.byTooltip('Quitar uno'));
    expect(cambios, isEmpty);
  });
}
