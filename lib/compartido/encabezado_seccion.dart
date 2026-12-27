import 'package:material_ui/material_ui.dart';

import '../nucleo/tema/colores.dart';
import '../nucleo/tema/tipografia.dart';

/// Título de sección con una acción opcional a la derecha.
class EncabezadoSeccion extends StatelessWidget {
  const EncabezadoSeccion(
    this.titulo, {
    super.key,
    this.accion,
    this.alPresionar,
  });

  final String titulo;
  final String? accion;
  final VoidCallback? alPresionar;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(titulo, style: Tipografia.titulo3)),
        if (accion != null)
          TextButton(
            onPressed: alPresionar,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              foregroundColor: Colores.primario,
              textStyle: Tipografia.etiquetaMediana,
            ),
            child: Text(accion!),
          ),
      ],
    );
  }
}
