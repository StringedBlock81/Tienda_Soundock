/// Da formato de pesos: 12499 → `$12,499`.
String formatearPesos(int monto) {
  final cifras = monto.abs().toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+$)'),
    (_) => ',',
  );
  return '${monto < 0 ? '-' : ''}\$$cifras';
}

/// Porcentaje de descuento redondeado, o `null` si no hay rebaja.
int? porcentajeDescuento({required int precio, int? precioAnterior}) {
  if (precioAnterior == null || precioAnterior <= precio) return null;
  return ((precioAnterior - precio) * 100 / precioAnterior).round();
}
