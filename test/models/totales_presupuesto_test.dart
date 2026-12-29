import 'package:flutter_test/flutter_test.dart';

import 'package:presupuesto_app/models/presupuesto/equipo.dart';
import 'package:presupuesto_app/models/presupuesto/mano_obra.dart';
import 'package:presupuesto_app/models/presupuesto/material.dart';

MaterialPresupuesto _material(double cantidad, double precio) =>
    MaterialPresupuesto(
      nombre: 'Cemento',
      categoria: 'Obra gris',
      unidad: 'bulto',
      cantidad: cantidad,
      precioUnitario: precio,
    );

void main() {
  group('MaterialPresupuesto.total', () {
    test('multiplica cantidad por precio', () {
      expect(_material(10, 25).total, 250);
    });

    test('con cantidad en cero es cero', () {
      expect(_material(0, 25).total, 0);
    });

    test('con cantidad decimal', () {
      expect(_material(2.5, 10).total, closeTo(25, 1e-9));
      expect(_material(0.5, 19.99).total, closeTo(9.995, 1e-9));
    });
  });

  group('ManoObra.costo', () {
    test('por día: personas x días x costo', () {
      final m = ManoObra(
        tipoPago: TipoPago.porDia,
        cantidadPersonas: 3,
        diasEstimados: 4,
        costoPorDia: 100,
      );
      expect(m.costo, 1200);
    });

    test('por día con personas o días en cero es cero', () {
      expect(
        ManoObra(
          tipoPago: TipoPago.porDia,
          cantidadPersonas: 0,
          diasEstimados: 4,
          costoPorDia: 100,
        ).costo,
        0,
      );
      expect(
        ManoObra(
          tipoPago: TipoPago.porDia,
          cantidadPersonas: 3,
          diasEstimados: 0,
          costoPorDia: 100,
        ).costo,
        0,
      );
    });

    test('por día con datos vacíos es cero', () {
      expect(ManoObra(tipoPago: TipoPago.porDia).costo, 0);
    });

    test('por día con costo decimal', () {
      final m = ManoObra(
        tipoPago: TipoPago.porDia,
        cantidadPersonas: 2,
        diasEstimados: 3,
        costoPorDia: 150.75,
      );
      expect(m.costo, closeTo(904.5, 1e-9));
    });

    test('por contrato usa el monto fijo', () {
      expect(
        ManoObra(tipoPago: TipoPago.porContrato, montoContrato: 1234.56).costo,
        1234.56,
      );
      expect(ManoObra(tipoPago: TipoPago.porContrato).costo, 0);
      expect(
        ManoObra(tipoPago: TipoPago.porContrato, montoContrato: 0).costo,
        0,
      );
    });
  });

  group('Equipo.total', () {
    test('multiplica costo por día por días', () {
      expect(Equipo(nombre: 'Mezcladora', costoPorDia: 80, dias: 5).total, 400);
    });

    test('con días en cero o costo en cero es cero', () {
      expect(Equipo(nombre: 'Mezcladora', costoPorDia: 80, dias: 0).total, 0);
      expect(Equipo(nombre: 'Mezcladora', costoPorDia: 0, dias: 5).total, 0);
    });

    test('con costo decimal', () {
      expect(
        Equipo(nombre: 'Andamio', costoPorDia: 45.5, dias: 3).total,
        closeTo(136.5, 1e-9),
      );
    });
  });
}
