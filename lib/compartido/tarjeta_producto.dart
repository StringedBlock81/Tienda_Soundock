import 'package:material_ui/material_ui.dart';

import '../dominio/modelos/producto.dart';
import '../dominio/servicios/precios.dart';
import '../nucleo/tema/colores.dart';
import '../nucleo/tema/medidas.dart';
import '../nucleo/tema/tipografia.dart';
import 'estilo_categoria.dart';
import 'insignia.dart';

/// Tarjeta de producto en cuadrícula o en lista.
class TarjetaProducto extends StatelessWidget {
  const TarjetaProducto({
    super.key,
    required this.producto,
    required this.esFavorito,
    required this.alPresionar,
    required this.alCambiarFavorito,
    this.enLista = false,
  });

  final Producto producto;
  final bool esFavorito;
  final VoidCallback alPresionar;
  final VoidCallback alCambiarFavorito;
  final bool enLista;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colores.superficie,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Radios.lg),
        side: const BorderSide(color: Colores.borde),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: alPresionar,
        child: enLista ? _lista() : _cuadricula(),
      ),
    );
  }

  Widget _cuadricula() {
    final descuento = porcentajeDescuento(
      precio: producto.precio,
      precioAnterior: producto.precioAnterior,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            SizedBox(
              height: 132,
              width: double.infinity,
              child: ImagenProducto(producto: producto, tamanoIcono: 61),
            ),
            if (descuento != null)
              Positioned(
                left: Espacios.sm,
                top: Espacios.sm,
                child: Insignia('-$descuento%', tono: TonoInsignia.peligro),
              ),
            Positioned(right: 0, top: 0, child: _favorito()),
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(Espacios.md),
          child: _Informacion(producto),
        ),
      ],
    );
  }

  Widget _lista() {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(Espacios.md),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(Radios.md),
                child: SizedBox(
                  width: 104,
                  height: 120,
                  child: ImagenProducto(producto: producto, tamanoIcono: 48),
                ),
              ),
              const SizedBox(width: Espacios.md),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: Espacios.xxl),
                  child: _Informacion(producto),
                ),
              ),
            ],
          ),
        ),
        Positioned(right: 4, top: 4, child: _favorito()),
      ],
    );
  }

  Widget _favorito() {
    // El círculo mide 32, pero el área táctil es de 48.
    return IconButton(
      tooltip: esFavorito ? 'Quitar de favoritos' : 'Agregar a favoritos',
      onPressed: alCambiarFavorito,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 48, height: 48),
      icon: CircleAvatar(
        radius: 16,
        backgroundColor: enLista ? Colores.fondo : Colores.superficie,
        child: Icon(
          esFavorito ? Icons.favorite : Icons.favorite_border,
          size: 18,
          color: esFavorito ? Colores.peligro : Colores.texto,
        ),
      ),
    );
  }
}

/// Imagen del producto, o el icono de su categoría si no tiene.
class ImagenProducto extends StatelessWidget {
  const ImagenProducto({
    super.key,
    required this.producto,
    required this.tamanoIcono,
  });

  final Producto producto;
  final double tamanoIcono;

  @override
  Widget build(BuildContext context) {
    final sustituto = DecoratedBox(
      decoration: BoxDecoration(gradient: producto.categoria.degradado),
      child: Center(
        child: Icon(
          producto.categoria.icono,
          size: tamanoIcono,
          color: Colores.textoSobreMarca,
        ),
      ),
    );
    if (producto.imagenes.isEmpty) return sustituto;
    return Image.asset(
      'Images_productos/${producto.imagenes.first}',
      fit: BoxFit.cover,
      semanticLabel: producto.nombre,
      errorBuilder: (_, _, _) => sustituto,
    );
  }
}

class _Informacion extends StatelessWidget {
  const _Informacion(this.producto);

  final Producto producto;

  @override
  Widget build(BuildContext context) {
    final secundario = Tipografia.cuerpoPequeno.copyWith(
      color: Colores.textoSecundario,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      spacing: Espacios.xs,
      children: [
        Text(
          producto.marca.toUpperCase(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Tipografia.etiquetaPequena.copyWith(
            color: Colores.textoSecundario,
          ),
        ),
        Text(
          // El salto reserva dos líneas para alinear las tarjetas.
          '${producto.nombre}\n',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Tipografia.etiquetaGrande,
        ),
        Row(
          spacing: Espacios.xs,
          children: [
            const Icon(Icons.star, size: 16, color: Colores.calificacion),
            Text(
              '${producto.calificacion.toStringAsFixed(1)} '
              '(${producto.totalResenas})',
              style: secundario,
            ),
          ],
        ),
        Wrap(
          spacing: Espacios.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              formatearPesos(producto.precio),
              style: Tipografia.precioMediano,
            ),
            if (producto.precioAnterior != null)
              Text(formatearPesos(producto.precioAnterior!), style: secundario),
          ],
        ),
      ],
    );
  }
}
