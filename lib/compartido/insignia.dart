import 'package:material_ui/material_ui.dart';

import '../nucleo/tema/colores.dart';
import '../nucleo/tema/medidas.dart';
import '../nucleo/tema/tipografia.dart';

enum TonoInsignia { primario, exito, advertencia, peligro, neutro }

/// Etiqueta corta de estado, descuento o novedad.
class Insignia extends StatelessWidget {
  const Insignia(this.texto, {super.key, this.tono = TonoInsignia.primario});

  final String texto;
  final TonoInsignia tono;

  @override
  Widget build(BuildContext context) {
    final (fondo, frente) = switch (tono) {
      TonoInsignia.primario => (Colores.primarioSuave, Colores.primario),
      TonoInsignia.exito => (Colores.exitoSuave, Colores.exito),
      TonoInsignia.advertencia => (
        Colores.advertenciaSuave,
        Colores.advertencia,
      ),
      TonoInsignia.peligro => (Colores.peligroSuave, Colores.peligro),
      TonoInsignia.neutro => (Colores.fondo, Colores.textoSecundario),
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(Radios.completo),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: Espacios.xs,
        ),
        child: Text(
          texto,
          style: Tipografia.etiquetaMediana.copyWith(color: frente),
        ),
      ),
    );
  }
}
