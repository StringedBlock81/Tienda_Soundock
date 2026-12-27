import 'package:flutter_test/flutter_test.dart';
import 'package:tienda_soundock/dominio/servicios/precios.dart';

void main() {
  test('da formato de pesos', () {
    expect(formatearPesos(0), r'$0');
    expect(formatearPesos(518), r'$518');
    expect(formatearPesos(2499), r'$2,499');
    expect(formatearPesos(1234567), r'$1,234,567');
    expect(formatearPesos(-631), r'-$631');
  });

  test('calcula el descuento solo si el precio bajó', () {
    expect(porcentajeDescuento(precio: 2499, precioAnterior: 2999), 17);
    expect(porcentajeDescuento(precio: 2499), isNull);
    expect(porcentajeDescuento(precio: 2499, precioAnterior: 2499), isNull);
  });
}
