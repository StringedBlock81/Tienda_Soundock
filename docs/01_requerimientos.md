# 1.1 Requerimientos y alcance del MVP

SOUNDOCK es una app Android de tienda en línea de audio profesional, estudio, producción y gaming. El MVP permite el recorrido completo: crear cuenta, encontrar un producto, comprarlo con **pago simulado** y consultar el pedido.

Prioridad MoSCoW: **D** Debe · **R** Debería · **P** Podría · **N** No tendrá (en el MVP).

## Requerimientos funcionales

| ID | Requerimiento | Prior. | Criterios de aceptación | Pantallas |
|---|---|:-:|---|---|
| RF-01 | Registro con correo y contraseña | D | Con datos válidos se crea la cuenta y se abre Inicio. Se rechazan: correo con formato inválido o ya registrado, teléfono distinto de 10 dígitos, contraseñas que no coinciden y términos sin aceptar, cada uno con su mensaje. | 03 |
| RF-02 | Inicio de sesión con correo | D | Con credenciales correctas abre Inicio; con incorrectas muestra un error y conserva el correo escrito. | 02 |
| RF-03 | Sesión persistente y cierre de sesión | D | Al cerrar y reabrir la app la sesión sigue activa. Al cerrar sesión se vuelve al acceso y no se puede regresar con «atrás». | 01, 18 |
| RF-04 | Recuperar contraseña | D | Al enviar un correo válido se muestra la confirmación y, si la cuenta existe, llega el enlace. | 04 |
| RF-05 | Acceso con Google | R | Al elegir una cuenta de Google se abre Inicio y se crea el perfil si no existía. | 02 |
| RF-06 | Acceso con Apple | P | Igual que RF-05. Requiere cuenta de pago de Apple Developer; si no hay, el botón avisa que no está disponible. | 02 |
| RF-07 | Inicio con categorías y destacados | D | Muestra el nombre del usuario, categorías y destacados. Tocar un elemento abre su catálogo o detalle. | 05 |
| RF-08 | Catálogo por categoría | D | Se ven las 6 categorías con su número real de productos. Tocar una muestra solo sus productos. | 06, 07 |
| RF-09 | Búsqueda por texto | D | Busca sin distinguir mayúsculas ni acentos, espera 400 ms tras la última tecla y muestra el número de resultados o un estado vacío. | 05, 06, 07 |
| RF-10 | Filtros y ordenamiento | D | Combina categoría, marca, precio y conexión. El botón indica cuántos resultados habrá y «Limpiar» quita todo. Ordena por relevancia, precio y calificación. | 07, 08 |
| RF-11 | Detalle de producto | D | Muestra imágenes, marca, precio, ahorro, descripción y especificaciones. La cantidad va de 1 a las existencias; sin existencias no se puede agregar. | 09 |
| RF-12 | Carrito persistente | D | Permite agregar, cambiar cantidad y eliminar. Se conserva al cerrar la app. El total siempre es subtotal + envío − descuento. | 12 |
| RF-13 | Cupones | R | SONIC10 descuenta 10 % del subtotal. Un cupón inexistente o vencido muestra un error y no cambia el total. | 12 |
| RF-14 | Dirección y método de entrega | D | No se avanza sin dirección válida (código postal de 5 dígitos). Estándar es gratis y exprés suma $149. | 13 |
| RF-15 | Pago simulado | D | Valida el formato de los campos, no hace cobros y no guarda el número completo ni el CVV. | 14 |
| RF-16 | Creación del pedido | D | Al pagar se crea el pedido con número único, se descuentan existencias y se vacía el carrito, todo o nada. | 14, 15 |
| RF-17 | Historial de pedidos | D | Lista solo los pedidos del usuario, del más reciente al más antiguo, con filtros Todos, En curso y Entregados. | 16 |
| RF-18 | Seguimiento de pedido | R | La línea de tiempo muestra cada estado con fecha y resalta el actual. | 17 |
| RF-19 | Favoritos | R | El corazón guarda o quita el producto y el cambio se refleja en todas las pantallas. | 05, 07, 09, 11 |
| RF-20 | Reseñas | R | Muestra promedio y distribución. Solo quien compró el producto puede reseñarlo, una vez. | 09, 10 |
| RF-21 | Volver a comprar | P | Agrega al carrito los productos del pedido que tengan existencias. | 16 |
| RF-22 | Perfil con datos y estadísticas | R | Muestra nombre, correo y número de pedidos, favoritos y cupones. | 18 |
| RF-23 | Meses sin intereses | P | Al elegir 3, 6 o 12 meses se muestra el pago mensual y se guarda en el pedido. | 14 |
| RF-24 | Cobros reales, facturación y paquetería real | N | — | — |
| RF-25 | Panel de administración | N | El catálogo se carga con un archivo JSON. | — |
| RF-26 | Notificaciones push, chat y versión iOS | N | — | — |

## Requerimientos no funcionales

| ID | Requerimiento | Prior. | Criterio de aceptación |
|---|---|:-:|---|
| RNF-01 | Rendimiento | D | Inicio visible en menos de 3 s con Wi-Fi en el celular de prueba, en modo release. Las listas cargan por páginas de 20. |
| RNF-02 | Usabilidad | D | Un usuario nuevo completa una compra sin ayuda en menos de 5 min. Áreas táctiles de 48 dp o más. |
| RNF-03 | Estados de la interfaz | D | Toda pantalla con datos remotos tiene estado de carga, vacío y error con «Reintentar». |
| RNF-04 | Seguridad básica | D | Las reglas de Firestore impiden leer o modificar datos de otro usuario. El repositorio no contiene claves privadas. |
| RNF-05 | Compatibilidad | D | Funciona en Android 8.0 (API 26) o superior, en vertical y con anchos de 360 a 430 dp. |
| RNF-06 | Fidelidad al diseño | R | Colores, tipografías y espaciados salen de los tokens del UI Kit. |
| RNF-07 | Mantenibilidad | R | `flutter analyze` sin avisos y pruebas unitarias de precios y carrito. |
| RNF-08 | Accesibilidad | R | Contraste de texto de 4.5:1 o más. La app no se rompe con la letra del sistema al 130 %. |

## Supuestos

- Precios en pesos mexicanos, enteros y con IVA incluido.
- La entrega es solo en México.
- Los estados del pedido se cambian a mano o de forma simulada, porque no hay paquetería real.
