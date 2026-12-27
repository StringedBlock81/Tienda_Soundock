# Tienda_Soundock
Proyecto semestral para la asignatura de Programación Móvil - Ing. en Sistemas - 5° Semestre

App Android de tienda en línea de audio profesional y de estudio, hecha en Flutter.

## Ejecutar en el celular

Requiere Flutter 3.47 o superior (`flutter --version`; se actualiza con `flutter upgrade`).

1. En el celular, activa *Opciones de desarrollador* y *Depuración por USB*, conéctalo y acepta el aviso.
2. En la terminal de VS Code, dentro de esta carpeta:

```
flutter pub get
flutter devices
flutter run
```

Por ahora, Inicio muestra una galería provisional con los componentes del UI Kit; la Fase 3 la reemplaza por la pantalla real.

## Productos

Las imágenes van en `Images_productos/` y los datos en `docs/productos.csv`, una fila por producto.

## Documentación

- [Requerimientos y alcance del MVP](docs/01_requerimientos.md)
- [UI Kit y backlog de pantallas](docs/02_ui_kit_y_backlog.md)
- [Arquitectura, datos y entorno](docs/03_arquitectura_y_datos.md)
