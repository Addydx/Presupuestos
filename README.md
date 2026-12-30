# Presupuesto App

Aplicación Flutter para crear presupuestos de trabajos de construcción. Los datos se guardan en el dispositivo con Hive (no hay servidor ni cuentas en el código).

## Para quién es

Según la pantalla "Información" de la app: constructores, contratistas, maestros de obra y albañiles que cotizan trabajos.

## Qué hace

- **Proyectos**: crear, editar y listar proyectos; cada proyecto tiene sus presupuestos.
- **Wizard de presupuesto**: captura guiada, una pregunta por pantalla, con borrador autoguardado.
- **Materiales**: catálogo con búsqueda y datos iniciales (se cargan si el catálogo está vacío); se pueden agregar y editar materiales.
- **Mano de obra**: pago por día (personas × días × costo por día) o por contrato.
- **Equipos**: equipos rentados agregados al presupuesto.
- **Finanzas**: imprevistos (por defecto 5 %), utilidad (por defecto 20 %) e IVA de 16 % opcional.
- **Resumen y PDF**: desglose del presupuesto y exportación a PDF (diálogo de imprimir/compartir del sistema).
- **Configuración**: opción para eliminar datos; el modo oscuro aparece como "Próximamente".

### Cálculo del total

Ver [calculadora_finanzas.dart](lib/services/calculadora_finanzas.dart):

```
costo directo = materiales + mano de obra + equipos
subtotal      = costo directo + imprevistos
precio final  = subtotal + utilidad
total         = precio final + IVA (16 %, si aplica)
```

## Cómo correrla

Requisitos: Flutter con Dart `^3.7.2` (ver `pubspec.yaml`). El proyecto tiene carpetas para android, ios, web, linux, macos y windows.

```bash
flutter pub get
flutter run
```

Revisiones:

```bash
flutter analyze
flutter test
```

Si cambias los modelos de Hive (`@HiveType`), los archivos `*.g.dart` se regeneran con `dart run build_runner build`.

## Estructura

- `lib/models/`: modelos Hive (proyectos y presupuestos).
- `lib/services/`: almacenamiento, cálculos financieros, semilla de materiales y PDF.
- `lib/screens/`: pantallas; varias carpetas tienen su propio `README.md` con detalle (presupuesto, materiales, equipos, finanzas).
- `test/`: pruebas de la calculadora financiera y de widgets.
