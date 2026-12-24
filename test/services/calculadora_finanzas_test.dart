import 'package:flutter_test/flutter_test.dart';

import 'package:presupuesto_app/models/presupuesto/finanzas.dart';
import 'package:presupuesto_app/services/calculadora_finanzas.dart';

void main() {
  final calc = CalculadoraFinanzas();

  group('costoDirecto', () {
    test('suma materiales, mano de obra y equipos', () {
      expect(
        calc.costoDirecto(
          totalMateriales: 1000,
          totalManoObra: 500,
          totalEquipos: 250,
        ),
        1750,
      );
    });

    test('con todo en cero es cero', () {
      expect(
        calc.costoDirecto(
          totalMateriales: 0,
          totalManoObra: 0,
          totalEquipos: 0,
        ),
        0,
      );
    });
  });

  group('imprevistos', () {
    test('aplica el porcentaje al costo directo', () {
      expect(calc.imprevistos(costoDirecto: 1000, porcentajeImprevistos: 10), 100);
    });

    test('devuelve 0 con costo o porcentaje no válido', () {
      expect(calc.imprevistos(costoDirecto: 0, porcentajeImprevistos: 10), 0);
      expect(calc.imprevistos(costoDirecto: -5, porcentajeImprevistos: 10), 0);
      expect(calc.imprevistos(costoDirecto: 1000, porcentajeImprevistos: -1), 0);
      expect(calc.imprevistos(costoDirecto: 1000, porcentajeImprevistos: 0), 0);
    });
  });

  group('utilidad', () {
    test('aplica el porcentaje al subtotal', () {
      expect(calc.utilidad(subtotal: 1100, porcentajeUtilidad: 20), 220);
    });

    test('devuelve 0 con subtotal o porcentaje no válido', () {
      expect(calc.utilidad(subtotal: 0, porcentajeUtilidad: 20), 0);
      expect(calc.utilidad(subtotal: 1100, porcentajeUtilidad: -1), 0);
    });
  });

  group('iva', () {
    test('calcula 16% cuando aplica', () {
      expect(calc.iva(precioFinal: 1000, aplicarIVA: true), closeTo(160, 1e-9));
    });

    test('devuelve 0 si no aplica o el precio no es positivo', () {
      expect(calc.iva(precioFinal: 1000, aplicarIVA: false), 0);
      expect(calc.iva(precioFinal: 0, aplicarIVA: true), 0);
      expect(calc.iva(precioFinal: -10, aplicarIVA: true), 0);
    });
  });

  group('totalFinal', () {
    test('suma precio final e IVA', () {
      expect(calc.totalFinal(precioFinal: 1000, iva: 160), 1160);
    });

    test('sin IVA es igual al precio final', () {
      expect(calc.totalFinal(precioFinal: 1000, iva: 0), 1000);
    });
  });

  group('calcularTodo', () {
    test('encadena todos los cálculos con IVA', () {
      final r = calc.calcularTodo(
        totalMateriales: 1000,
        totalManoObra: 500,
        totalEquipos: 500,
        finanzas: Finanzas(
          porcentajeImprevistos: 10,
          porcentajeUtilidad: 20,
          aplicarIVA: true,
        ),
      );
      expect(r['costoDirecto'], 2000);
      expect(r['imprevistos'], closeTo(200, 1e-9));
      expect(r['subtotal'], closeTo(2200, 1e-9));
      expect(r['utilidad'], closeTo(440, 1e-9));
      expect(r['precioFinal'], closeTo(2640, 1e-9));
      expect(r['iva'], closeTo(422.4, 1e-9));
      expect(r['totalFinal'], closeTo(3062.4, 1e-9));
    });

    test('sin IVA el total es el precio final', () {
      final r = calc.calcularTodo(
        totalMateriales: 1000,
        totalManoObra: 500,
        totalEquipos: 500,
        finanzas: Finanzas(
          porcentajeImprevistos: 10,
          porcentajeUtilidad: 20,
          aplicarIVA: false,
        ),
      );
      expect(r['iva'], 0);
      expect(r['totalFinal'], closeTo(2640, 1e-9));
    });
  });
}
