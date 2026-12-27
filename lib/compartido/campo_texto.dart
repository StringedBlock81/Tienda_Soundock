import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../nucleo/tema/colores.dart';
import '../nucleo/tema/tipografia.dart';

/// Campo de formulario con etiqueta. El foco y el error salen del tema.
class CampoTexto extends StatefulWidget {
  const CampoTexto({
    super.key,
    required this.etiqueta,
    this.sugerencia,
    this.controlador,
    this.validador,
    this.esContrasena = false,
    this.tipoTeclado,
    this.formatos,
    this.accionTeclado = TextInputAction.next,
    this.autocompletado,
  });

  final String etiqueta;
  final String? sugerencia;
  final TextEditingController? controlador;
  final FormFieldValidator<String>? validador;
  final bool esContrasena;
  final TextInputType? tipoTeclado;
  final List<TextInputFormatter>? formatos;
  final TextInputAction accionTeclado;
  final Iterable<String>? autocompletado;

  @override
  State<CampoTexto> createState() => _CampoTextoState();
}

class _CampoTextoState extends State<CampoTexto> {
  late bool _oculto = widget.esContrasena;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(
          child: Text(
            widget.etiqueta,
            style: Tipografia.etiquetaMediana.copyWith(
              color: Colores.textoSecundario,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Semantics(
          label: widget.etiqueta,
          child: TextFormField(
            controller: widget.controlador,
            validator: widget.validador,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            obscureText: _oculto,
            keyboardType: widget.tipoTeclado,
            inputFormatters: widget.formatos,
            textInputAction: widget.accionTeclado,
            autofillHints: widget.autocompletado,
            style: Tipografia.cuerpoMediano,
            decoration: InputDecoration(
              hintText: widget.sugerencia,
              suffixIcon: widget.esContrasena
                  ? IconButton(
                      tooltip: _oculto
                          ? 'Mostrar contraseña'
                          : 'Ocultar contraseña',
                      onPressed: () => setState(() => _oculto = !_oculto),
                      icon: Icon(
                        _oculto ? LucideIcons.eye : LucideIcons.eyeOff,
                        size: 20,
                        color: Colores.textoSecundario,
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}
