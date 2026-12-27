import 'package:material_ui/material_ui.dart';

import 'nucleo/rutas.dart';
import 'nucleo/tema/tema.dart';

void main() => runApp(const AplicacionSoundock());

class AplicacionSoundock extends StatefulWidget {
  const AplicacionSoundock({super.key});

  @override
  State<AplicacionSoundock> createState() => _AplicacionSoundockState();
}

class _AplicacionSoundockState extends State<AplicacionSoundock> {
  final _enrutador = crearEnrutador();

  @override
  void dispose() {
    _enrutador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SOUNDOCK',
      debugShowCheckedModeBanner: false,
      theme: crearTema(),
      routerConfig: _enrutador,
    );
  }
}
