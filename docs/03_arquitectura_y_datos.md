# 1.3 Arquitectura, datos y entorno

## Arquitectura por capas

```mermaid
flowchart TB
  subgraph Presentación
    PAN[Pantallas y widgets] --> PRO[Proveedores · ChangeNotifier]
  end
  subgraph Dominio
    MOD[Modelos]
    SER[Servicios · precios, cupones, validaciones]
    CON[Contratos de repositorio]
  end
  subgraph Datos
    REP[Repositorios Firebase]
  end
  PRO --> SER
  PRO --> CON
  REP -.implementa.-> CON
  SER & CON --> MOD
  REP --> FB[(Firebase: Auth, Firestore)]
```

- Una pantalla nunca llama a Firebase: lee de un proveedor y este usa el contrato del repositorio. Así las pruebas usan repositorios falsos.
- Los cálculos de precio viven en `dominio`, sin dependencias de Flutter.

```text
lib/
├── main.dart
├── nucleo/            tema y rutas
├── compartido/        los widgets del UI Kit
├── dominio/           modelos/ · servicios/ · contratos/
├── datos/             repositorios/
└── funcionalidades/   pantallas y proveedores por módulo
    ├── acceso/        01–04
    ├── catalogo/      05–08
    ├── producto/      09–11
    ├── carrito/       12
    ├── compra/        13–15
    └── cuenta/        16–18
```

Las carpetas se crean cuando tengan contenido. Clases, métodos y variables van en español y sin acentos ni ñ (`resenas`), salvo lo que imponen Dart, Flutter y los paquetes (`build`, `initState`).

## Modelo de datos (Cloud Firestore)

```mermaid
erDiagram
  USUARIO ||--o{ FAVORITO : guarda
  USUARIO ||--o{ ARTICULO_CARRITO : tiene
  USUARIO ||--o{ DIRECCION : registra
  USUARIO ||--o{ METODO_PAGO : registra
  USUARIO ||--o{ PEDIDO : realiza
  USUARIO ||--o{ RESENA : escribe
  CATEGORIA ||--o{ PRODUCTO : agrupa
  PRODUCTO ||--o{ RESENA : recibe
  PRODUCTO ||--o{ FAVORITO : "aparece en"
  PRODUCTO ||--o{ ARTICULO_CARRITO : "aparece en"
  CUPON |o--o{ PEDIDO : descuenta
  PEDIDO ||--|{ ARTICULO_PEDIDO : contiene
  PEDIDO ||--|{ ESTADO_PEDIDO : registra
  PRODUCTO ||--o{ ARTICULO_PEDIDO : "se copia en"
```

| Ruta | Campos |
|---|---|
| `usuarios/{uid}` | nombre, correo, telefono, fechaRegistro |
| `usuarios/{uid}/favoritos/{productoId}` | fecha |
| `usuarios/{uid}/carrito/{productoId}` | cantidad, fecha |
| `usuarios/{uid}/direcciones/{id}` | alias, destinatario, telefono, calle, codigoPostal, colonia, ciudad, predeterminada |
| `usuarios/{uid}/metodosPago/{id}` | tipo (tarjeta, paypal, spei_oxxo), marca, ultimos4 |
| `categorias/{id}` | nombre, icono, orden, totalProductos |
| `productos/{id}` | nombre, marca, categoriaId, descripcion, precio, precioAnterior, existencias, imagenes[], conexiones[], especificaciones[], etiquetas[], envioGratis, esNuevo, destacado, calificacion, totalResenas, terminosBusqueda[] |
| `productos/{id}/resenas/{uid}` | nombreUsuario, estrellas, comentario, fotos[], verificada, fecha |
| `cupones/{codigo}` | porcentaje, activo, vigencia |
| `pedidos/{id}` | numero, usuarioId, fecha, estado, articulos[], direccion{}, entrega{tipo, costo}, pago{tipo, ultimos4, meses}, cupon, subtotal, descuento, total, historialEstados[] |

- **Montos:** enteros en pesos. El descuento se redondea al peso (10 % de $6,307 = $631, como en el diseño).
- **Pedido:** `articulos`, `direccion` y `pago` son copias, para que un cambio de precio posterior no altere el historial. `historialEstados` guarda `{estado, fecha}` con: confirmado, preparando, en_camino, entregado o cancelado.
- **Carrito:** no guarda precios; se leen del producto al mostrarlo y al pagar.
- **Reseñas:** el id es el `uid`, lo que garantiza una por usuario y producto.
- **Búsqueda:** Firestore no busca texto completo. Se consulta `terminosBusqueda` (palabras en minúsculas y sin acentos) y los demás filtros se aplican en la app, suficiente para unas decenas de productos.
- **Seguridad:** cada usuario accede solo a sus subcolecciones y pedidos. Catálogo de solo lectura. Como no hay servidor propio, la app calcula el total y descuenta existencias; es aceptable con pago simulado, pero no con cobros reales.

## Decisiones de la Fase 2

- **Imágenes:** van dentro de la app, en `Images_productos/`, porque Cloud Storage exige el [plan Blaze](https://firebase.google.com/docs/storage/faqs-storage-changes-announced-sept-2024), de pago por uso y con tarjeta registrada.
- **Fuentes:** van dentro de la app, en `assets/fuentes/`, en lugar de usar `google_fonts`, que las descarga al abrirla.
- **Iconos:** `lucide_icons_flutter`, la familia que usa el UI Kit.
- **Acceso con Apple (RF-06), pendiente:** requiere una cuenta de pago de Apple Developer.

## Entorno

| Elemento | Versión o valor |
|---|---|
| Flutter | 3.47 o superior (creado con 3.50.4) |
| Identificador Android | `com.soundock.tienda_soundock` |
| Android mínimo | 8.0 (API 26) |
| Paquetes de la Fase 2 | `provider`, `go_router`, `lucide_icons_flutter`, `firebase_core`, `firebase_auth`, `cloud_firestore` |

Material se importa desde `package:material_ui/material_ui.dart`; el import antiguo `package:flutter/material.dart` está [obsoleto desde Flutter 3.50](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui).

**Ramas:** `main` guarda lo entregable y `develop` el trabajo en curso. Cada fase entra a `develop` por pull request y, al aprobarse, pasa a `main`.
