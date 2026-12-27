import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../dominio/modelos/categoria.dart';

/// Icono y degradado con los que el UI Kit representa cada categoría.
extension EstiloCategoria on Categoria {
  IconData get icono => switch (this) {
    Categoria.audifonos => LucideIcons.headphones,
    Categoria.microfonos => LucideIcons.mic,
    Categoria.bocinas => LucideIcons.speaker,
    Categoria.interfaces => LucideIcons.slidersVertical,
    Categoria.gaming => LucideIcons.gamepad2,
    Categoria.cables => LucideIcons.zap,
  };

  LinearGradient get degradado {
    final (inicio, fin) = switch (this) {
      Categoria.audifonos => (0xFF0E1A3D, 0xFF1F6BFF),
      Categoria.microfonos => (0xFF1B1040, 0xFF7C5CFF),
      Categoria.bocinas => (0xFF082A3A, 0xFF19D3FF),
      Categoria.interfaces => (0xFF101828, 0xFF4B5F94),
      Categoria.gaming => (0xFF2A0F3A, 0xFF7C5CFF),
      Categoria.cables => (0xFF0E1A3D, 0xFF19D3FF),
    };
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(inicio), Color(fin)],
    );
  }
}
