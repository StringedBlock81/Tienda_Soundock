import 'package:material_ui/material_ui.dart';

import '../nucleo/tema/colores.dart';
import '../nucleo/tema/medidas.dart';
import '../nucleo/tema/tipografia.dart';

/// Opción seleccionable para filtros.
class Ficha extends StatelessWidget {
  const Ficha(
    this.texto, {
    super.key,
    this.seleccionada = false,
    this.alPresionar,
  });

  final String texto;
  final bool seleccionada;
  final VoidCallback? alPresionar;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: seleccionada,
      child: Material(
        color: seleccionada ? Colores.primario : Colores.superficie,
        shape: StadiumBorder(
          side: seleccionada
              ? BorderSide.none
              : const BorderSide(color: Colores.borde),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: alPresionar,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Espacios.lg,
              vertical: 10,
            ),
            child: Text(
              texto,
              style: Tipografia.etiquetaMediana.copyWith(
                color: seleccionada
                    ? Colores.textoSobreMarca
                    : Colores.textoSecundario,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
