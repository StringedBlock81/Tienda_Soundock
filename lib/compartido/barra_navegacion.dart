import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../nucleo/tema/colores.dart';
import '../nucleo/tema/medidas.dart';
import '../nucleo/tema/tipografia.dart';

/// Barra inferior con las cuatro secciones principales.
class BarraNavegacion extends StatelessWidget {
  const BarraNavegacion({
    super.key,
    required this.indiceActivo,
    required this.alSeleccionar,
  });

  final int indiceActivo;
  final ValueChanged<int> alSeleccionar;

  static const _pestanas = [
    (LucideIcons.house, 'Inicio'),
    (LucideIcons.layoutGrid, 'Catálogo'),
    (LucideIcons.heart, 'Favoritos'),
    (LucideIcons.user, 'Perfil'),
  ];

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colores.superficie,
      shape: const Border(top: BorderSide(color: Colores.borde)),
      child: SafeArea(
        top: false,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 72),
          child: Row(
            children: [
              for (final (indice, (icono, etiqueta)) in _pestanas.indexed)
                Expanded(
                  child: ElementoNavegacion(
                    icono: icono,
                    etiqueta: etiqueta,
                    activo: indice == indiceActivo,
                    alPresionar: () => alSeleccionar(indice),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class ElementoNavegacion extends StatelessWidget {
  const ElementoNavegacion({
    super.key,
    required this.icono,
    required this.etiqueta,
    required this.activo,
    required this.alPresionar,
  });

  final IconData icono;
  final String etiqueta;
  final bool activo;
  final VoidCallback alPresionar;

  @override
  Widget build(BuildContext context) {
    final color = activo ? Colores.primario : Colores.textoSecundario;
    return Semantics(
      button: true,
      selected: activo,
      child: InkResponse(
        onTap: alPresionar,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 7),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 30,
                decoration: BoxDecoration(
                  color: activo ? Colores.primarioSuave : Colors.transparent,
                  borderRadius: BorderRadius.circular(Radios.completo),
                ),
                child: Icon(icono, size: 22, color: color),
              ),
              const SizedBox(height: Espacios.xs),
              Text(
                etiqueta,
                maxLines: 1,
                style: Tipografia.etiquetaMediana.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
