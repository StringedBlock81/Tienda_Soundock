import 'package:material_ui/material_ui.dart';

import 'colores.dart';
import 'medidas.dart';
import 'tipografia.dart';

/// Tema global con los tokens del UI Kit.
ThemeData crearTema() {
  OutlineInputBorder bordeCampo(Color color, double grosor) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(Radios.md),
        borderSide: BorderSide(color: color, width: grosor),
      );

  return ThemeData(
    fontFamily: 'Inter',
    scaffoldBackgroundColor: Colores.fondo,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colores.primario,
      primary: Colores.primario,
      secondary: Colores.acento,
      tertiary: Colores.violeta,
      error: Colores.peligro,
      surface: Colores.superficie,
      onSurface: Colores.texto,
    ),
    textTheme: const TextTheme(
      displayLarge: Tipografia.display,
      headlineLarge: Tipografia.titulo1,
      headlineMedium: Tipografia.titulo2,
      headlineSmall: Tipografia.titulo3,
      bodyLarge: Tipografia.cuerpoGrande,
      bodyMedium: Tipografia.cuerpoMediano,
      bodySmall: Tipografia.cuerpoPequeno,
      labelLarge: Tipografia.etiquetaGrande,
      labelMedium: Tipografia.etiquetaMediana,
      labelSmall: Tipografia.etiquetaPequena,
    ),
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: Colores.superficie,
      contentPadding: const EdgeInsets.all(Espacios.lg),
      hintStyle: Tipografia.cuerpoMediano.copyWith(
        color: Colores.textoDeshabilitado,
      ),
      errorStyle: Tipografia.cuerpoPequeno.copyWith(color: Colores.peligro),
      enabledBorder: bordeCampo(Colores.borde, 1),
      focusedBorder: bordeCampo(Colores.primario, 2),
      errorBorder: bordeCampo(Colores.peligro, 2),
      focusedErrorBorder: bordeCampo(Colores.peligro, 2),
    ),
  );
}
