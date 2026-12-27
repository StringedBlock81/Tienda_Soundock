import 'categoria.dart';

class Producto {
  const Producto({
    required this.id,
    required this.nombre,
    required this.marca,
    required this.categoria,
    required this.precio,
    this.precioAnterior,
    this.descripcion = '',
    this.existencias = 0,
    this.imagenes = const [],
    this.conexiones = const [],
    this.especificaciones = const [],
    this.etiquetas = const [],
    this.envioGratis = false,
    this.esNuevo = false,
    this.destacado = false,
    this.calificacion = 0,
    this.totalResenas = 0,
  });

  final String id;
  final String nombre;
  final String marca;
  final Categoria categoria;

  /// Pesos mexicanos, sin centavos.
  final int precio;
  final int? precioAnterior;
  final String descripcion;
  final int existencias;

  /// Rutas dentro de `Images_productos/`.
  final List<String> imagenes;
  final List<String> conexiones;
  final List<String> especificaciones;
  final List<String> etiquetas;
  final bool envioGratis;
  final bool esNuevo;
  final bool destacado;
  final double calificacion;
  final int totalResenas;

  bool get disponible => existencias > 0;
}
