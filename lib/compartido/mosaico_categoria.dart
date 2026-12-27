import 'package:material_ui/material_ui.dart';

import '../dominio/modelos/categoria.dart';
import '../nucleo/tema/colores.dart';
import '../nucleo/tema/medidas.dart';
import '../nucleo/tema/tipografia.dart';
import 'estilo_categoria.dart';

/// Acceso rápido a una categoría.
class MosaicoCategoria extends StatelessWidget {
  const MosaicoCategoria({
    super.key,
    required this.categoria,
    required this.alPresionar,
  });

  final Categoria categoria;
  final VoidCallback alPresionar;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: alPresionar,
      borderRadius: BorderRadius.circular(Radios.lg),
      child: SizedBox(
        width: 76,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: Colores.primarioSuave,
                borderRadius: BorderRadius.circular(Radios.lg),
              ),
              child: Icon(categoria.icono, size: 28, color: Colores.primario),
            ),
            const SizedBox(height: Espacios.sm),
            Text(
              categoria.nombreCorto,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Tipografia.etiquetaMediana,
            ),
          ],
        ),
      ),
    );
  }
}
