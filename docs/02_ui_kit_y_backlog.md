# 1.2 UI Kit y backlog de pantallas

Fuente: [UI Kit SOUNDOCK en Figma](https://www.figma.com/design/kd0JcjdSjsS2slCVUGwYrU). Páginas: Fundamentos, Componentes y Pantallas. Marco base de 412 × 891 dp.

## Design tokens

**Color**

| Token | Valor | Token | Valor |
|---|---|---|---|
| bg/app | `#F2F5FB` | text/primary | `#0A0F1E` |
| bg/surface | `#FFFFFF` | text/secondary | `#5B6479` |
| bg/dark | `#0A0F1E` | text/disabled | `#9AA3B8` |
| bg/dark-elevated | `#141B33` | text/on-brand | `#FFFFFF` |
| bg/primary-soft | `#E3ECFF` | text/on-dark | `#FFFFFF` |
| bg/accent-soft | `#DDF7FF` | text/on-dark-muted | `#9AA5BF` |
| bg/disabled | `#E2E7F2` | border/default | `#DAE1F0` |
| brand/primary | `#1F6BFF` | border/strong | `#B8C2DA` |
| brand/primary-pressed | `#1450C7` | border/on-dark | `#26304D` |
| brand/accent | `#19D3FF` | status/success · soft | `#12B76A` · `#DDF6EA` |
| brand/violet | `#7C5CFF` | status/warning · soft | `#F79009` · `#FEF0D7` |
| rating | `#FFB400` | status/danger · soft | `#F04438` · `#FEE4E2` |

**Tipografía** (tamaño/interlineado; ambas familias están en Google Fonts, no hace falta sustituirlas)

| Space Grotesk | | Inter | |
|---|---|---|---|
| Display/XL | Bold 32/38 | Body/Large · Medium · Small | Regular 16/24 · 14/20 · 12/16 |
| Heading/H1 · H2 | Bold 24/30 · 20/26 | Label/Large · Medium · Small | SemiBold 14/20 · 12/16 · 10/14 |
| Heading/H3 | Medium 17/22 | Button | SemiBold 15/20 |
| Price/Large · Medium | Bold 22/28 · 16/20 | | |

**Espaciado:** xs 4 · sm 8 · md 12 · lg 16 · xl 24 · 2xl 32
**Radios:** sm 8 · md 12 · lg 16 · xl 24 · full 999

## Componentes (14)

| # | Figma | Widget | Variantes | Tamaño (dp) |
|--:|---|---|---|---|
| 1 | Header | `Encabezado` | Marca, Regresar | 412 × 88 |
| 2 | GestureBar | No se programa: la dibuja Android | Claro, Oscuro | 412 × 24 |
| 3 | NavItem | `ElementoNavegacion` | 4 pestañas, activo/inactivo | 103 × 64 |
| 4 | NavBar | `BarraNavegacion` | 4 pestañas | 412 × 72 |
| 5 | Button | `Boton` | Primario, Secundario, Contorno, Peligro; normal/deshabilitado | 364 × 52 |
| 6 | Chip | `Ficha` | Normal, Seleccionada | alto 36 |
| 7 | Badge | `Insignia` | Primario, Éxito, Advertencia, Peligro, Neutro | alto 24 |
| 8 | Input | `CampoTexto` | Texto, Contraseña; normal/foco/error | 364 × 74 (error 96) |
| 9 | Stepper | `SelectorCantidad` | — | 108 × 36 |
| 10 | SearchBar | `BarraBusqueda` | — | 364 × 52 |
| 11 | SectionHeader | `EncabezadoSeccion` | — | 364 × 22 |
| 12 | CategoryTile | `MosaicoCategoria` | 6 categorías | 76 × 88 |
| 13 | ListRow | `FilaOpcion` | 6 opciones | 364 × 60 |
| 14 | ProductCard | `TarjetaProducto` | Cuadrícula, Lista | 176 × 260 / 364 × 146 |

## Mapa de navegación

El prototipo de Figma no tiene enlaces entre pantallas; este mapa se dedujo de sus botones.

```mermaid
flowchart LR
  P01[01 Splash] -->|Comenzar| P03[03 Crear cuenta]
  P01 -->|Ya tengo una cuenta| P02[02 Iniciar sesión]
  P01 -->|sesión activa| P05
  P02 <--> P03
  P02 <--> P04[04 Recuperar contraseña]
  P02 --> P05
  P03 --> P05
  subgraph Barra inferior
    P05[05 Inicio]
    P06[06 Catálogo]
    P11[11 Favoritos]
    P18[18 Mi perfil]
  end
  P05 & P06 --> P07[07 Resultados]
  P07 <--> P08[08 Filtros]
  P05 & P07 & P11 --> P09[09 Detalle]
  P09 --> P10[10 Reseñas]
  P05 & P06 & P07 & P09 --> P12[12 Mi carrito]
  P12 --> P13[13 Dirección] --> P14[14 Pago] --> P15[15 Compra confirmada]
  P15 -->|Volver al inicio| P05
  P15 -->|Ver mi pedido| P17[17 Seguimiento]
  P18 --> P16[16 Mis pedidos] --> P17
  P18 -->|Cerrar sesión| P02
```

## Backlog de pantallas

Todas se desarrollan en la Fase 3, un archivo `.dart` por pantalla, en el orden de la tabla. La historia se lee «Como cliente quiero…». Cada pantalla se da por terminada cuando cumple sus RF, coincide con Figma y tiene sus estados de carga, vacío y error si usa datos remotos.

| # | Pantalla · archivo | Quiero… | Tareas | RF |
|--:|---|---|---|---|
| 01 | Splash · `pantalla_splash` | conocer la app y elegir cómo entrar | Degradado, logotipo y onda; saltar a Inicio si hay sesión | 03 |
| 02 | Iniciar sesión · `pantalla_iniciar_sesion` | entrar a mi cuenta | Formulario, validación, botones Google y Apple | 02, 05, 06 |
| 03 | Crear cuenta · `pantalla_crear_cuenta` | registrarme | 5 campos, validaciones, casilla de términos | 01 |
| 04 | Recuperar contraseña · `pantalla_recuperar_contrasena` | recuperar mi acceso | Envío del enlace y confirmación | 04 |
| 05 | Inicio · `pantalla_inicio` | descubrir productos | Saludo, buscador, banner, categorías, destacados | 07, 09, 19 |
| 06 | Catálogo · `pantalla_catalogo` | explorar por categoría | Fichas rápidas y 6 tarjetas con conteo | 08, 09 |
| 07 | Resultados · `pantalla_resultados` | encontrar un producto | Búsqueda con espera, fichas, orden, paginación | 08, 09, 10, 19 |
| 08 | Filtros · `pantalla_filtros` | acotar los resultados | Hoja inferior, rango de precio, conteo en vivo | 10 |
| 09 | Detalle · `pantalla_detalle_producto` | decidir si lo compro | Carrusel, insignias, especificaciones, cantidad | 11, 19, 20 |
| 10 | Reseñas · `pantalla_resenas` | leer y dar opiniones | Promedio, barras, filtros, alta de reseña | 20 |
| 11 | Favoritos · `pantalla_favoritos` | guardar lo que me interesa | Cuadrícula y filtro por categoría | 19 |
| 12 | Mi carrito · `pantalla_carrito` | revisar mi compra | Cantidades, eliminar, cupón, totales | 12, 13 |
| 13 | Dirección de envío · `pantalla_direccion_envio` | decir dónde recibirlo | Indicador de pasos, formulario, tipo de entrega | 14 |
| 14 | Método de pago · `pantalla_metodo_pago` | pagar | 3 métodos, validadores, meses, crear pedido | 15, 16, 23 |
| 15 | Compra confirmada · `pantalla_compra_confirmada` | saber que se completó | Resumen y accesos; «atrás» no vuelve al pago | 16 |
| 16 | Mis pedidos · `pantalla_pedidos` | ver mis compras | Pestañas, tarjetas por estado, volver a comprar | 17, 21 |
| 17 | Seguimiento · `pantalla_seguimiento` | saber dónde va mi pedido | Línea de tiempo y tarjeta de ubicación | 18 |
| 18 | Mi perfil · `pantalla_perfil` | administrar mi cuenta | Datos, estadísticas, opciones, cerrar sesión | 03, 22 |

## Diferencias encontradas en el diseño

| Hallazgo | Propuesta |
|---|---|
| Los títulos «Destacados» (05) y «Categorías» (06) son blancos sobre fondo claro y no se leen | Usar `text/primary` |
| La barra inferior dice «Explorar» y «Wishlist», pero sus variantes se llaman Catálogo y Favoritos | Mostrar «Catálogo» y «Favoritos» |
| Las tarjetas muestran siempre −20 %, aunque el precio da otro valor (ARC-900: −17 %, como en la 09) | Calcularlo con los precios |
| La calificación 4.8 de la 10 no coincide con su distribución de estrellas, que da 4.7 | Calcularla con las reseñas |
| El número de pedido usa el prefijo «SZ-» | Usar «SD-» |
| El paso 3 «Confirmar» no tiene pantalla de revisión previa | La 15 funciona como paso 3 |
| No hay diseño para: avisos (campana), lista de direcciones, métodos guardados, ayuda, escribir reseña, términos, kits de estudio y detalle de un pedido cancelado | Escribir reseña: hoja inferior. Kits: abre Resultados. Pedido cancelado: usa la 17. Lo demás: mensaje «Próximamente», salvo que se diseñe |
