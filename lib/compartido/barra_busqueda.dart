import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../nucleo/tema/colores.dart';
import '../nucleo/tema/medidas.dart';
import '../nucleo/tema/tipografia.dart';

/// Buscador con botón de filtros. Con [alPresionar] funciona como acceso
/// directo a la pantalla de búsqueda y no se puede escribir en él.
class BarraBusqueda extends StatelessWidget {
  const BarraBusqueda({
    super.key,
    this.controlador,
    this.alCambiar,
    this.alPresionar,
    required this.alAbrirFiltros,
  });

  final TextEditingController? controlador;
  final ValueChanged<String>? alCambiar;
  final VoidCallback? alPresionar;
  final VoidCallback alAbrirFiltros;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 52),
      padding: const EdgeInsets.only(left: Espacios.lg, right: 2),
      decoration: BoxDecoration(
        color: Colores.superficie,
        border: Border.all(color: Colores.borde),
        borderRadius: BorderRadius.circular(Radios.completo),
      ),
      child: Row(
        children: [
          const Icon(
            LucideIcons.search,
            size: 20,
            color: Colores.textoSecundario,
          ),
          const SizedBox(width: Espacios.sm),
          Expanded(
            child: TextField(
              controller: controlador,
              onChanged: alCambiar,
              onTap: alPresionar,
              readOnly: alPresionar != null,
              textInputAction: TextInputAction.search,
              style: Tipografia.cuerpoMediano,
              decoration: const InputDecoration(
                hintText: 'Busca audífonos, micrófonos…',
                isCollapsed: true,
                contentPadding: EdgeInsets.zero,
                filled: false,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Filtros',
            onPressed: alAbrirFiltros,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: 48, height: 48),
            icon: const CircleAvatar(
              radius: 20,
              backgroundColor: Colores.primario,
              child: Icon(
                LucideIcons.slidersVertical,
                size: 18,
                color: Colores.textoSobreMarca,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
