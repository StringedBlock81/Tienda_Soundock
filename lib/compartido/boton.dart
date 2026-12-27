import 'package:material_ui/material_ui.dart';

import '../nucleo/tema/colores.dart';
import '../nucleo/tema/medidas.dart';
import '../nucleo/tema/tipografia.dart';

enum EstiloBoton { primario, secundario, contorno, peligro }

/// Botón de ancho completo. Sin [alPresionar] queda deshabilitado.
class Boton extends StatelessWidget {
  const Boton(
    this.texto, {
    super.key,
    required this.alPresionar,
    this.estilo = EstiloBoton.primario,
    this.icono,
    this.cargando = false,
  });

  final String texto;
  final VoidCallback? alPresionar;
  final EstiloBoton estilo;
  final IconData? icono;
  final bool cargando;

  @override
  Widget build(BuildContext context) {
    final (fondo, frente) = switch (estilo) {
      EstiloBoton.primario => (Colores.primario, Colores.textoSobreMarca),
      EstiloBoton.secundario => (Colores.primarioSuave, Colores.primario),
      EstiloBoton.contorno => (Colores.superficie, Colores.texto),
      EstiloBoton.peligro => (Colores.peligro, Colores.textoSobreMarca),
    };
    return FilledButton(
      onPressed: cargando ? null : alPresionar,
      style: FilledButton.styleFrom(
        backgroundColor: fondo,
        foregroundColor: frente,
        disabledBackgroundColor: Colores.fondoDeshabilitado,
        disabledForegroundColor: Colores.textoDeshabilitado,
        minimumSize: const Size.fromHeight(52),
        textStyle: Tipografia.boton,
        side: estilo == EstiloBoton.contorno && alPresionar != null
            ? const BorderSide(color: Colores.bordeFuerte, width: 1.5)
            : null,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Radios.md),
        ),
      ),
      child: cargando
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: Espacios.sm,
              children: [
                if (icono != null) Icon(icono, size: 20),
                Flexible(child: Text(texto, textAlign: TextAlign.center)),
              ],
            ),
    );
  }
}
