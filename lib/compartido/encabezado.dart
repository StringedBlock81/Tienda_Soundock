import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../nucleo/tema/colores.dart';
import '../nucleo/tema/medidas.dart';
import '../nucleo/tema/tipografia.dart';

/// Barra superior: con la marca, o con título y botón de regresar.
class Encabezado extends StatelessWidget implements PreferredSizeWidget {
  const Encabezado.marca({
    super.key,
    this.alAbrirAvisos,
    this.alAbrirCarrito,
    this.carritoConArticulos = false,
  }) : titulo = null,
       alRegresar = null;

  const Encabezado.regresar({
    super.key,
    required String this.titulo,
    this.alRegresar,
    this.alAbrirCarrito,
    this.carritoConArticulos = false,
  }) : alAbrirAvisos = null;

  final String? titulo;
  final VoidCallback? alRegresar;
  final VoidCallback? alAbrirAvisos;

  /// Si es `null`, no se muestra el carrito.
  final VoidCallback? alAbrirCarrito;
  final bool carritoConArticulos;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final esMarca = titulo == null;
    return AppBar(
      backgroundColor: Colores.fondoOscuro,
      surfaceTintColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      toolbarHeight: 56,
      automaticallyImplyLeading: false,
      centerTitle: !esMarca,
      titleSpacing: Espacios.lg,
      leadingWidth: 60,
      leading: esMarca
          ? null
          : Padding(
              padding: const EdgeInsets.only(left: Espacios.md),
              child: _BotonCircular(
                icono: LucideIcons.chevronLeft,
                descripcion: 'Regresar',
                alPresionar: alRegresar ?? () => Navigator.maybePop(context),
              ),
            ),
      title: esMarca
          ? const _Marca()
          : Text(
              titulo!,
              style: Tipografia.titulo3.copyWith(
                color: Colores.textoSobreOscuro,
              ),
            ),
      actions: [
        if (alAbrirAvisos != null)
          _BotonCircular(
            icono: LucideIcons.bell,
            descripcion: 'Avisos',
            alPresionar: alAbrirAvisos!,
          ),
        if (alAbrirCarrito != null)
          _BotonCircular(
            icono: LucideIcons.shoppingCart,
            descripcion: 'Mi carrito',
            alPresionar: alAbrirCarrito!,
            conPunto: carritoConArticulos,
          ),
        const SizedBox(width: Espacios.md),
      ],
    );
  }
}

class _Marca extends StatelessWidget {
  const _Marca();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(LucideIcons.audioLines, size: 26, color: Colores.acento),
        const SizedBox(width: Espacios.sm),
        Text(
          'SOUNDOCK',
          style: Tipografia.titulo2.copyWith(color: Colores.textoSobreOscuro),
        ),
      ],
    );
  }
}

class _BotonCircular extends StatelessWidget {
  const _BotonCircular({
    required this.icono,
    required this.descripcion,
    required this.alPresionar,
    this.conPunto = false,
  });

  final IconData icono;
  final String descripcion;
  final VoidCallback alPresionar;
  final bool conPunto;

  @override
  Widget build(BuildContext context) {
    // El círculo mide 40, pero el área táctil es de 48.
    return IconButton(
      tooltip: descripcion,
      onPressed: alPresionar,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 48, height: 48),
      icon: Container(
        width: 40,
        height: 40,
        decoration: const BoxDecoration(
          color: Colores.fondoOscuroElevado,
          shape: BoxShape.circle,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(icono, size: 20, color: Colores.textoSobreOscuro),
            if (conPunto)
              const Positioned(
                left: 25,
                top: 6,
                child: CircleAvatar(radius: 5, backgroundColor: Colores.acento),
              ),
          ],
        ),
      ),
    );
  }
}
