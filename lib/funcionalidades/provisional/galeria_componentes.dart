import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../compartido/barra_busqueda.dart';
import '../../compartido/boton.dart';
import '../../compartido/campo_texto.dart';
import '../../compartido/encabezado.dart';
import '../../compartido/encabezado_seccion.dart';
import '../../compartido/ficha.dart';
import '../../compartido/fila_opcion.dart';
import '../../compartido/insignia.dart';
import '../../compartido/mosaico_categoria.dart';
import '../../compartido/selector_cantidad.dart';
import '../../compartido/tarjeta_producto.dart';
import '../../dominio/modelos/categoria.dart';
import '../../dominio/modelos/producto.dart';
import '../../nucleo/tema/medidas.dart';

/// Muestra los componentes para compararlos con Figma. Se elimina en la
/// Fase 3, cuando exista la pantalla de inicio.
class GaleriaComponentes extends StatefulWidget {
  const GaleriaComponentes({super.key});

  @override
  State<GaleriaComponentes> createState() => _GaleriaComponentesState();
}

class _GaleriaComponentesState extends State<GaleriaComponentes> {
  static const _ejemplo = Producto(
    id: 'ejemplo',
    nombre: 'Nombre del producto en dos líneas',
    marca: 'Marca',
    categoria: Categoria.audifonos,
    precio: 2499,
    precioAnterior: 2999,
    calificacion: 4.8,
    totalResenas: 128,
  );

  int _cantidad = 1;
  int _ficha = 0;
  bool _favorito = false;

  void _nada() {}

  TarjetaProducto _tarjeta({bool enLista = false}) => TarjetaProducto(
    producto: _ejemplo,
    esFavorito: _favorito,
    enLista: enLista,
    alPresionar: _nada,
    alCambiarFavorito: () => setState(() => _favorito = !_favorito),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Encabezado.marca(
        alAbrirAvisos: _nada,
        alAbrirCarrito: _nada,
        carritoConArticulos: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(Espacios.xl),
        children: [
          BarraBusqueda(alAbrirFiltros: _nada),
          const SizedBox(height: Espacios.lg),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final categoria in Categoria.values)
                  MosaicoCategoria(categoria: categoria, alPresionar: _nada),
              ],
            ),
          ),
          EncabezadoSeccion(
            'Destacados',
            accion: 'Ver todo',
            alPresionar: _nada,
          ),
          Row(
            spacing: Espacios.md,
            children: [
              Expanded(child: _tarjeta()),
              Expanded(child: _tarjeta()),
            ],
          ),
          const SizedBox(height: Espacios.md),
          _tarjeta(enLista: true),
          const SizedBox(height: Espacios.lg),
          Wrap(
            spacing: Espacios.sm,
            children: [
              for (final (indice, texto) in [
                'Todo',
                'Estudio',
                'Gaming',
              ].indexed)
                Ficha(
                  texto,
                  seleccionada: indice == _ficha,
                  alPresionar: () => setState(() => _ficha = indice),
                ),
            ],
          ),
          const SizedBox(height: Espacios.lg),
          Wrap(
            spacing: Espacios.sm,
            runSpacing: Espacios.sm,
            children: [
              for (final tono in TonoInsignia.values)
                Insignia(tono.name, tono: tono),
            ],
          ),
          const SizedBox(height: Espacios.lg),
          Align(
            alignment: Alignment.centerLeft,
            child: SelectorCantidad(
              cantidad: _cantidad,
              maximo: 5,
              alCambiar: (valor) => setState(() => _cantidad = valor),
            ),
          ),
          const SizedBox(height: Espacios.lg),
          CampoTexto(
            etiqueta: 'Correo electrónico',
            sugerencia: 'tu@correo.com',
            validador: (valor) =>
                valor!.contains('@') ? null : 'Revisa este campo',
          ),
          const SizedBox(height: Espacios.md),
          const CampoTexto(
            etiqueta: 'Contraseña',
            sugerencia: '••••••••',
            esContrasena: true,
          ),
          const SizedBox(height: Espacios.lg),
          for (final estilo in EstiloBoton.values) ...[
            Boton(estilo.name, estilo: estilo, alPresionar: _nada),
            const SizedBox(height: Espacios.sm),
          ],
          const Boton('deshabilitado', alPresionar: null),
          const SizedBox(height: Espacios.lg),
          FilaOpcion(
            icono: LucideIcons.package,
            texto: 'Mis pedidos',
            alPresionar: _nada,
          ),
        ],
      ),
    );
  }
}
