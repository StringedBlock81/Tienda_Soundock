import 'package:flutter_test/flutter_test.dart';
import 'package:tienda_soundock/main.dart';

void main() {
  testWidgets('la app inicia y muestra su nombre', (probador) async {
    await probador.pumpWidget(const AplicacionSoundock());
    expect(find.text('SOUNDOCK'), findsOneWidget);
  });
}
