import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../nucleo/tema/colores.dart';
import '../nucleo/tema/tipografia.dart';

/// Control de cantidad entre 1 y [maximo].
class SelectorCantidad extends StatelessWidget {
  const SelectorCantidad({
    super.key,
    required this.cantidad,
    required this.maximo,
    required this.alCambiar,
  });

  final int cantidad;
  final int maximo;
  final ValueChanged<int> alCambiar;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colores.superficie,
      shape: const StadiumBorder(side: BorderSide(color: Colores.borde)),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: 108,
        height: 36,
        child: Row(
          children: [
            _boton(LucideIcons.minus, 'Quitar uno', cantidad > 1, -1),
            Expanded(
              child: Text(
                '$cantidad',
                textAlign: TextAlign.center,
                style: Tipografia.etiquetaGrande,
              ),
            ),
            _boton(LucideIcons.plus, 'Agregar uno', cantidad < maximo, 1),
          ],
        ),
      ),
    );
  }

  Widget _boton(IconData icono, String texto, bool activo, int cambio) {
    return IconButton(
      tooltip: texto,
      onPressed: activo ? () => alCambiar(cantidad + cambio) : null,
      padding: EdgeInsets.zero,
      style: IconButton.styleFrom(
        fixedSize: const Size.square(36),
        minimumSize: const Size.square(36),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      icon: Icon(
        icono,
        size: 16,
        color: activo ? Colores.texto : Colores.textoDeshabilitado,
      ),
    );
  }
}
