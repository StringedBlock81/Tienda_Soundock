import 'package:material_ui/material_ui.dart';

import '../../compartido/encabezado.dart';
import '../../nucleo/tema/tipografia.dart';

/// Ocupa el lugar de una pantalla que se construye en la Fase 3.
class PantallaProvisional extends StatelessWidget {
  const PantallaProvisional(this.titulo, {super.key});

  final String titulo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Encabezado.marca(),
      body: Center(child: Text('$titulo: Fase 3', style: Tipografia.titulo2)),
    );
  }
}
