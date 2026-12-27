import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../nucleo/tema/colores.dart';
import '../nucleo/tema/medidas.dart';
import '../nucleo/tema/tipografia.dart';

/// Fila de menú con icono, como las del perfil.
class FilaOpcion extends StatelessWidget {
  const FilaOpcion({
    super.key,
    required this.icono,
    required this.texto,
    required this.alPresionar,
  });

  final IconData icono;
  final String texto;
  final VoidCallback alPresionar;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colores.superficie,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Radios.md),
        side: const BorderSide(color: Colores.borde),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: alPresionar,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Espacios.lg,
            vertical: 10,
          ),
          child: Row(
            spacing: Espacios.md,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: Colores.primarioSuave,
                child: Icon(icono, size: 20, color: Colores.primario),
              ),
              Expanded(child: Text(texto, style: Tipografia.etiquetaGrande)),
              const Icon(
                LucideIcons.chevronRight,
                size: 20,
                color: Colores.textoSecundario,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
