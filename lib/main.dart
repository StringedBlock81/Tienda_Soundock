import 'package:material_ui/material_ui.dart';

void main() => runApp(const AplicacionSoundock());

class AplicacionSoundock extends StatelessWidget {
  const AplicacionSoundock({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'SOUNDOCK',
      debugShowCheckedModeBanner: false,
      // Pantalla provisional: la Fase 2 agrega el tema y la navegación.
      home: Scaffold(
        backgroundColor: Color(0xFF0A0F1E),
        body: Center(
          child: Text(
            'SOUNDOCK',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
