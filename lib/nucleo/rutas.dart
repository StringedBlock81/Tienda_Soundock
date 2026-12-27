import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../compartido/barra_navegacion.dart';
import '../funcionalidades/provisional/galeria_componentes.dart';
import '../funcionalidades/provisional/pantalla_provisional.dart';

/// Direcciones de las pantallas principales. La Fase 3 agrega las demás.
abstract final class Rutas {
  static const inicio = '/inicio';
  static const catalogo = '/catalogo';
  static const favoritos = '/favoritos';
  static const perfil = '/perfil';
}

GoRouter crearEnrutador() => GoRouter(
  initialLocation: Rutas.inicio,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (_, _, navegacion) => Scaffold(
        body: navegacion,
        bottomNavigationBar: BarraNavegacion(
          indiceActivo: navegacion.currentIndex,
          alSeleccionar: (indice) => navegacion.goBranch(
            indice,
            initialLocation: indice == navegacion.currentIndex,
          ),
        ),
      ),
      branches: [
        _rama(Rutas.inicio, const GaleriaComponentes()),
        _rama(Rutas.catalogo, const PantallaProvisional('Catálogo')),
        _rama(Rutas.favoritos, const PantallaProvisional('Favoritos')),
        _rama(Rutas.perfil, const PantallaProvisional('Mi perfil')),
      ],
    ),
  ],
);

StatefulShellBranch _rama(String ruta, Widget pantalla) => StatefulShellBranch(
  routes: [GoRoute(path: ruta, builder: (_, _) => pantalla)],
);
