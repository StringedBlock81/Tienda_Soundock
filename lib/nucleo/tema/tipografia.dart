import 'package:material_ui/material_ui.dart';

import 'colores.dart';

/// Estilos de texto del UI Kit.
abstract final class Tipografia {
  static const _titulos = 'SpaceGrotesk';
  static const _texto = 'Inter';

  static const display = TextStyle(
    fontFamily: _titulos,
    fontWeight: FontWeight.w700,
    fontSize: 32,
    height: 38 / 32,
    letterSpacing: -0.64,
    color: Colores.texto,
  );
  static const titulo1 = TextStyle(
    fontFamily: _titulos,
    fontWeight: FontWeight.w700,
    fontSize: 24,
    height: 30 / 24,
    letterSpacing: -0.24,
    color: Colores.texto,
  );
  static const titulo2 = TextStyle(
    fontFamily: _titulos,
    fontWeight: FontWeight.w700,
    fontSize: 20,
    height: 26 / 20,
    letterSpacing: 0,
    color: Colores.texto,
  );
  static const titulo3 = TextStyle(
    fontFamily: _titulos,
    fontWeight: FontWeight.w500,
    fontSize: 17,
    height: 22 / 17,
    letterSpacing: 0,
    color: Colores.texto,
  );
  static const precioGrande = TextStyle(
    fontFamily: _titulos,
    fontWeight: FontWeight.w700,
    fontSize: 22,
    height: 28 / 22,
    letterSpacing: 0,
    color: Colores.texto,
  );
  static const precioMediano = TextStyle(
    fontFamily: _titulos,
    fontWeight: FontWeight.w700,
    fontSize: 16,
    height: 20 / 16,
    letterSpacing: 0,
    color: Colores.texto,
  );

  static const cuerpoGrande = TextStyle(
    fontFamily: _texto,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    height: 24 / 16,
    letterSpacing: 0,
    color: Colores.texto,
  );
  static const cuerpoMediano = TextStyle(
    fontFamily: _texto,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 20 / 14,
    letterSpacing: 0,
    color: Colores.texto,
  );
  static const cuerpoPequeno = TextStyle(
    fontFamily: _texto,
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: 0,
    color: Colores.texto,
  );
  static const etiquetaGrande = TextStyle(
    fontFamily: _texto,
    fontWeight: FontWeight.w600,
    fontSize: 14,
    height: 20 / 14,
    letterSpacing: 0,
    color: Colores.texto,
  );
  static const etiquetaMediana = TextStyle(
    fontFamily: _texto,
    fontWeight: FontWeight.w600,
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: 0,
    color: Colores.texto,
  );
  static const etiquetaPequena = TextStyle(
    fontFamily: _texto,
    fontWeight: FontWeight.w600,
    fontSize: 10,
    height: 14 / 10,
    letterSpacing: 0.4,
    color: Colores.texto,
  );
  static const boton = TextStyle(
    fontFamily: _texto,
    fontWeight: FontWeight.w600,
    fontSize: 15,
    height: 20 / 15,
    letterSpacing: 0,
  );
}
