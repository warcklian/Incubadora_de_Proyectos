# Plan maestro — Sistema web de fidelidad por puntos

**Última actualización:** 2026-04-16

## Objetivo

Ofrecer a una tienda pequeña un **programa de puntos** acumulables y canjeables, operado desde **navegador web** (sin instalar app en el teléfono del cliente), **sin modificar** el software de cobro actual en tablet (escaneo de códigos de barras; aplicación desconocida o sin acceso al código).

El mismo despliegue debe permitir **crecer después** en el mismo hosting (por ejemplo: carta, pedidos en línea, dark kitchen, otras líneas de producto).

## Restricciones conocidas

- El **POS o caja** actual sigue calculando el total en la tablet; el sistema de puntos **no** se integra por API con esa app en la fase inicial.
- Tras cada venta, el personal registra en la web el **identificador del cliente** y el **monto** (u otra magnitud acordada) para acreditar puntos.
- Los clientes pueden consultar saldo y reglas desde **web** (opcional: enlace con token o solo lectura).

## Datos a especificar antes de fijar reglas definitivas

Completa estos valores con datos reales del negocio; sobre ellos se calibran acumulación, canje y caducidad.

| Dato | Valor (completar) | Notas |
|------|-------------------|--------|
| Moneda y país | | Unifica formato en tickets y en la web. |
| Ticket promedio estimado | | Base para simular puntos por visita. |
| Margen bruto aproximado (%) | | Tope razonable del “costo” del programa respecto al margen. |
| Frecuencia de compra típica | | Ayuda a definir plazos de caducidad y campañas. |
| Productos o categorías excluidos del programa | | Opcional (margen bajo o restricciones comerciales). |
| Política de devoluciones | | Cómo se restan o anulan puntos ante devolución parcial/total. |
| Límite máximo de saldo en puntos (opcional) | | Reduce exposición si un cliente acumula mucho. |

## Reglas de puntos — modelo habitual (a calibrar)

### Acumulación

- Esquema típico: **puntos proporcionales al monto de compra** (por ejemplo, **1 punto por cada N unidades monetarias** de compra elegible).
- Los parámetros **N**, redondeo (hacia abajo en el ticket completo) y exclusiones se definen cuando estén completos los datos de la tabla anterior.

### Canje

- Los puntos se canjean por **descuento en compras** y/o por **productos o promociones** de una lista definida por el comercio.
- El **valor monetario de 1 punto al canjear** es un parámetro de negocio (debe mantenerse por debajo del margen que el local quiera dedicar al programa).

### Caducidad

- Objetivo de negocio: **incentivar visitas recurrentes** y evitar saldos eternos.
- Modelos frecuentes: **inactividad** (ej. sin compras que acrediten puntos en X meses) y/o **antigüedad del saldo** (más complejo de explicar e implementar).
- Plazo concreto, reglas de aviso al cliente y excepciones: **definir** antes del desarrollo.

## Ejemplo numérico ilustrativo (no sustituye datos reales)

Supuestos solo para **orientar** el orden de magnitud; recalcular cuando existan ticket promedio y margen reales.

| Parámetro | Ejemplo |
|-----------|---------|
| Ticket promedio | 350 (unidades monetarias) |
| Acumulación | 1 punto por cada 10 de compra |
| Puntos por ticket promedio | 35 puntos |
| Valor al canjear (ejemplo) | 1 punto = 0,25 unidades monetarias de descuento |
| Costo aproximado del programa si se canjea todo ese saldo | ~2,5 % del ticket de esa compra |

**Texto de cartel posible (ajustar números):** cada cierta cantidad de compra suma puntos; cada cierta cantidad de puntos equivale a un descuento concreto en la siguiente compra, según tablas publicadas en tienda y en la web.

## Flujo operativo sin integración con el POS

1. Cobro habitual en la tablet (códigos de barras, total).
2. En la **web de puntos** (mismo tablet en otra pestaña u otro dispositivo): identificar cliente (por ejemplo **teléfono normalizado**) y registrar **monto elegible** para acreditar.
3. Canje: misma web; descontar puntos según reglas; dejar **trazabilidad** (historial).

## Stack, lenguaje y framework (propuesta MVP)

Elección orientativa para **una sola base de código web**, API y vistas en el mismo repositorio, desplegable en hosting estándar (Node). Se puede **sustituir** por stack equivalente si el equipo ya domina otra pila; antes de codificar, **congelar** la decisión en el repositorio del producto.

| Capa | Propuesta | Notas |
|------|-----------|--------|
| Lenguaje | **TypeScript** | Tipado en front y back; menos errores en reglas de negocio y dinero. |
| Framework web full-stack | **Next.js** (App Router) | Rutas por carpetas, componentes de servidor, API o *server actions* para lógica en servidor; buen encaje con tablet y móvil vía navegador. |
| UI | **React** (incluido en Next.js) | Ecosistema amplio; componentes táctiles sencillos. |
| Estilos | **Tailwind CSS** | Maquetación rápida; tema claro/oscuro opcional más adelante. |
| Base de datos | **PostgreSQL** | Transacciones y consistencia para saldos e historial. |
| Acceso a datos | **Prisma** u **Drizzle** | Esquema versionado y migraciones. |
| Autenticación (personal) | **Auth.js** (NextAuth) u opción equivalente con sesión en servidor | Solo empleados/admin en panel; ver política de sesión en “Consideraciones”. |
| Vista “solo cliente” | Ruta pública con **token opaco** en URL o login por SMS/email (según presupuesto) | Saldo sin app instalada; alcance a acordar. |
| Despliegue | **Vercel**, **Railway**, **Fly.io**, VPS con **Node** | Misma app sirve HTML y API; variables de entorno para secretos. |

**Alternativas válidas:** Remix + React; **SvelteKit**; backend **FastAPI** o **NestJS** + front **React/Vite** en dos proyectos (más coordinación). Para MVP unificado, la fila superior reduce fricción.

## Estructura de carpetas (orientativa en el repo del producto)

Rutas relativas al **directorio raíz del proyecto** al extraerlo del contenedor de incubación (nombre del carpeta raíz libre, p. ej. `fidelidad-tienda/`).

```text
fidelidad-tienda/
├── .env.example
├── package.json
├── tsconfig.json
├── next.config.mjs
├── prisma/
│   ├── schema.prisma
│   └── migrations/
├── public/
│   └── (favicon, logo del comercio cuando exista)
├── src/
│   ├── app/
│   │   ├── layout.tsx
│   │   ├── page.tsx                    # landing o redirección según rol
│   │   ├── (public)/                   # rutas sin sesión de empleado
│   │   │   ├── saldo/[token]/page.tsx  # consulta cliente (solo lectura)
│   │   │   └── legal/page.tsx          # términos del programa
│   │   ├── (staff)/                    # panel cajero/admin; layout con auth
│   │   │   ├── login/page.tsx
│   │   │   ├── caja/page.tsx           # buscar cliente, acreditar, canje rápido
│   │   │   ├── clientes/
│   │   │   ├── movimientos/
│   │   │   └── admin/                  # reglas, usuarios, informes
│   │   └── api/                        # o route handlers / server actions
│   │       ├── auth/
│   │       ├── puntos/
│   │       └── webhooks/               # reservado para integraciones futuras
│   ├── components/
│   │   ├── ui/                         # botones, campos, modales reutilizables
│   │   └── staff/                      # buscador cliente, resumen saldo, etc.
│   ├── lib/
│   │   ├── db.ts
│   │   ├── puntos/                     # reglas: acumulación, canje, caducidad
│   │   └── auth.ts
│   └── styles/
│       └── globals.css
└── README.md
```

- **`(public)` / `(staff)`:** agrupadores de rutas de Next.js; los nombres pueden variar.
- **Dominios futuros** (pedidos, menú): nuevas carpetas bajo `src/app/` o un prefijo `app/(tienda)/` sin mezclar lógica de puntos en los mismos componentes salvo piezas compartidas en `components/ui/`.

## Diseño y maquetado (cómo se verá)

### Principios de interfaz

- **Uso en tablet en mostrador:** botones grandes, pocos pasos, **monto** y **teléfono** visibles sin scroll en pantallas clave.
- **Contraste y lectura:** texto legible a distancia corta; evitar solo color para estados (añadir icono o etiqueta).
- **Errores:** mensajes claros (“cliente no encontrado”, “saldo insuficiente”); confirmación antes de canjes que descuenten muchos puntos.
- **Marca:** colores y logo del comercio (placeholders hasta que el cliente entregue identidad visual).

### Mapa de pantallas (MVP)

| Pantalla | Usuario | Propósito |
|----------|---------|-----------|
| Inicio / entrada | Todos | Enlace a login personal, acceso a consulta pública de saldo si aplica. |
| Login empleado | Cajero, admin | Usuario/contraseña o método acordado; sin exponer datos de clientes aquí. |
| Caja (home operativo) | Cajero | Buscar por teléfono; ver nombre y saldo; acciones principales. |
| Acreditar puntos | Cajero | Confirmar monto elegible; mostrar puntos generados; registrar movimiento. |
| Canjear puntos | Cajero | Elegir tipo de canje (descuento en pesos / ítems); confirmar nuevo saldo. |
| Alta rápida de cliente | Cajero | Teléfono + nombre opcional si no existe. |
| Historial | Cajero / admin | Lista filtrable por cliente o por fecha. |
| Administración | Admin | Parámetros de reglas (o solo lectura si las reglas son solo por despliegue), usuarios del panel, exportación básica. |
| Consulta pública de saldo | Cliente | Solo lectura; token en URL o identificación mínima acordada. |
| Legal / condiciones | Cliente | Texto fijo del programa. |

### Maquetas textuales (wireframe de referencia)

No sustituyen a un mockup visual en Figma o similar; sirven para alinear desarrollo y cliente.

**Caja (vista principal en tablet, orientación horizontal opcional)**

```text
+------------------------------------------------------------------+
| [Logo]  Fidelidad                          [Usuario] [Cerrar sesión]|
+------------------------------------------------------------------+
| Buscar cliente:  [ +52 ________________ ]  [ Buscar ]            |
|                                                                   |
|  Juan Pérez          Tel: ***1234        Saldo:  1 240 pts       |
|  Equivalencia aprox.: $____ (si aplica)                           |
+------------------------------------------------------------------+
|  [ Acreditar por compra ]    [ Canjear puntos ]   [ + Cliente ]  |
+------------------------------------------------------------------+
| Últimos movimientos (este cliente)                                |
|  12 abr  10:32  +35 pts   Compra $350                             |
|  05 abr  18:01  -100 pts  Canje descuento                        |
+------------------------------------------------------------------+
```

**Acreditar por compra (modal o paso siguiente)**

```text
+----------------------------------+
| Acreditar puntos                  |
| Monto de la compra (elegible):    |
| [ __________ ]  [ Confirmar ]      |
|                                   |
| Puntos a sumar:  __ (preview)     |
| [ Cancelar ]                      |
+----------------------------------+
```

**Canjear**

```text
+----------------------------------+
| Canjear puntos                    |
| Saldo actual: 1 240 pts           |
| Tipo: ( ) Descuento  ( ) Premio  |
| Puntos a usar: [ _____ ]          |
| [ Confirmar canje ]  [ Cancelar ] |
+----------------------------------+
```

**Consulta pública (móvil del cliente, solo lectura)**

```text
+----------------------------------+
| [Nombre comercio]                 |
| Tu saldo                          |
|                                   |
|      1 240 puntos                 |
|                                   |
| Próximo vencimiento: ... (si hay) |
| Condiciones del programa [link]   |
+----------------------------------+
```

### Entregables visuales opcionales

- [ ] Mockups de alta fidelidad (Figma u otra herramienta) con **colores y tipografías** del negocio.
- [ ] Un **flujo en una sola página** impreso o PDF para capacitar al personal de caja.

## Consideraciones para el desarrollo

### Producto y alcance

- **Roles:** al menos cajero/empleado y administrador; opcional solo lectura para el cliente (saldo, reglas, caducidades próximas).
- **Historial de movimientos:** acreditación, canje, ajuste manual, caducidad, anulación por devolución; con fecha y referencia mínima (sin depender del POS).
- **Reglas versionadas:** cambios futuros de “puntos por peso” o valor de canje sin perder integridad de movimientos antiguos (definir estrategia: vigencia por fechas o por versión de regla).

### Técnico

- **Stack y árbol de carpetas:** ver secciones **Stack, lenguaje y framework** y **Estructura de carpetas**; ajustar nombres de rutas al framework definitivo.
- **Todo el cálculo de saldo y caducidad en servidor**; el cliente web no es fuente de verdad.
- **Autenticación** robusta para el panel de empleados; sesiones cortas o segundo factor si el riesgo lo justifica.
- **Copias de seguridad y retención** de la base de datos acordes al volumen y a la normativa local si aplica.
- **Rendimiento modesto** al inicio; diseño que permita **módulos nuevos** (pedidos, menú, horarios) como rutas o servicios bajo el mismo dominio.

### Legal, comunicación y operación

- Textos claros de **condiciones del programa** (canje no convertible en efectivo salvo que la ley local exija otro tratamiento).
- Comunicación de **caducidad** y, si aplica, avisos antes del vencimiento.
- Procedimiento ante **disputas** de saldo (contacto, revisión de historial).

### Evolución en el mismo hosting

- Misma **API y base** pueden soportar después: catálogo online, pedidos, zonas de reparto, campañas; conviene separar **dominio lógico** de fidelidad del resto para no acoplar todo en un solo módulo monolítico desde el día uno (definición arquitectónica en la fase de implementación).

## Criterios de aceptación (borrador)

- [ ] Reglas de acumulación, canje y caducidad acordadas y documentadas con números reales (tabla “Datos a especificar”).
- [ ] Flujo de caja probado: venta en POS ajeno + registro web sin doble error sistemático.
- [ ] Cliente puede verificar saldo y condiciones por web sin instalar app (según alcance acordado).
- [ ] Historial auditable y respaldo de datos definidos.
- [ ] Estructura del repositorio y pantallas principales alineadas con este plan (o desviaciones registradas en el README del producto).
- [ ] Maquetas o revisión visual de caja y consulta cliente aceptada por el comercio (puede ser wireframe acordado o mockup en herramienta de diseño).

## Próximos pasos de planificación

- [ ] Completar la tabla de datos con el comercio.
- [ ] Fijar parámetros numéricos definitivos y textos legales/comerciales.
- [ ] Validar o ajustar stack, hosting y estructura de carpetas en el workspace donde se implemente el producto (la propuesta base ya figura arriba).
- [ ] Opcional: mockups de alta fidelidad (Figma u otro) con marca del negocio.
- [ ] Extraer esta carpeta o copiar el plan al repositorio del producto cuando comience el desarrollo.
