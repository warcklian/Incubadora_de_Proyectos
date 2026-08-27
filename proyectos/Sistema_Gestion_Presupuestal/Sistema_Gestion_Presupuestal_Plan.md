# Plan maestro — Sistema de Gestión Presupuestal

**Última actualización:** 2026-08-27 (portabilidad de rutas + Oficios como referencia local en extracción)  
**Carpeta del proyecto (en incubadora):** `proyectos/Sistema_Gestion_Presupuestal/`  
**Nombre de producto:** Sistema de Gestión Presupuestal  
**Estado del plan:** incubación / **solo planificación**. El código se implementará en **otro agente/workspace** tras extraer el proyecto.  
**Proyecto de referencia:** `Sistema_Gestion_Oficios` — solo consulta, **nunca modificar**. En el equipo del usuario suele vivir junto a otros repos bajo una carpeta de código (ejemplo local no versionado: `D:\CODE\Sistema_Gestion_Oficios`). Esa ruta de máquina **no** se usa como ruta fija del producto ni se espera montarla en la incubadora cloud.

---

## 1. Contexto y objetivo

### Problema

Las dependencias y áreas administrativas necesitan controlar **partidas presupuestales** desde lo general (cuánto se autorizó) hasta lo particular (en qué factura o documento se gastó cada centavo), sin perder la cadena de momentos del gasto: autorización → compromiso → devengo → ejercicio → pago.

### Valor entregado

Una aplicación web con **tres bloques tipo tabla (estilo hoja de cálculo)**, navegables de lo general a lo particular, que permitan:

1. Ver y administrar el **presupuesto autorizado** por partida / clave.
2. Registrar y consultar lo **comprometido** (reservas y formalizaciones).
3. Detallar **devengado / ejercido / pagado** con evidencia documental (factura, CLC, pago, etc.).

### No-objetivos (fase actual)

- No implementar en esta incubadora el código del producto (solo este plan).
- No modificar `Sistema_Gestion_Oficios`.
- No contabilidad completa CONAC (pólizas, matriz de conversión, estados financieros oficiales) en el MVP.
- No módulo de ingresos (estimado / recaudado) en el MVP.
- No nómina, adquisiciones completas, obra pública ni activo fijo (pueden ser fases posteriores).
- No integración bancaria en tiempo real ni CFDI/SAT automático en el MVP (adjuntos PDF/XML opcionales sí).

---

## 2. Investigación de dominio (síntesis verificable)

### 2.1 Marco normativo mexicano (referencia de diseño)

Según la **LGCG** y el **Manual de Contabilidad Gubernamental / CONAC**, los momentos contables del **gasto** son:

| Momento | Definición operativa (resumen) |
|---------|--------------------------------|
| **Aprobado / Autorizado** | Techo legal o administrativo autorizado para gastar en la partida. |
| **Modificado** | Aprobado ± ampliaciones, reducciones, transferencias (adecuaciones). |
| **Comprometido** | Acto jurídico (contrato, pedido, etc.) que formaliza relación con terceros; reserva el presupuesto. |
| **Devengado** | Reconocimiento de obligación de pago al recibir bienes/servicios a satisfacción (o por sentencia/ley). |
| **Ejercido** | Emisión de cuenta por liquidar certificada (CLC) o documento equivalente aprobado. |
| **Pagado** | Desembolso que cancela total o parcialmente la obligación. |

Fuentes consultadas (2026-08-27):

- Manuales de Contabilidad Gubernamental (entes públicos / CONAC), p. ej. definiciones de momentos en documentación estatal (Yucatán, Querétaro, DIF municipales).
- Productos GRP comerciales (Mágnitus, SAACG.NET, Gluon, NuCont, CONFFYA, DCS): módulos de presupuesto, control de disponibilidad, adecuaciones, reportes analíticos, usuarios/roles, expedientes electrónicos.

### 2.2 Ciclo operativo típico en software GRP

Flujo documental habitual (útil para mapear pantallas):

```text
Partida autorizada
  → Suficiencia / precompromiso (opcional)
    → Compromiso (contrato, OC, pedido)
      → Devengo (factura / avance / recepción)
        → Ejercido (CLC / autorización de pago)
          → Pagado (transferencia / cheque / SPEI)
```

Regla de oro de **control de fondos**: no permitir compromiso o pago que exceda el **disponible** =  
`modificado − comprometido` (o variante según política: algunos usan disponible = modificado − max(comprometido, ejercido) según diseño; **decidir en reglas de negocio**).

### 2.3 Características que suelen tener estos programas (inventario)

| Área | Características frecuentes | ¿MVP SGP? |
|------|----------------------------|-----------|
| Catálogo presupuestal | Clave presupuestal CONAC (admin/funcional/programática/objeto del gasto, etc.), ejercicio fiscal, UR | Sí (**estructura CONAC**, no código interno suelto) |
| Autorizado / modificado | Carga inicial, ampliaciones, reducciones, transferencias | Sí (autorizado + adecuaciones básicas) |
| Disponibilidad | Cálculo en tiempo real, bloqueo por sobregiro | Sí |
| Compromisos | Contratos, pedidos, precompromisos | Sí (compromiso + monto) |
| Devengo–pago | Facturas, CLC, pagos parciales; **también** modo pago directo (configurable) | Sí (ambos modos; prevalente a decidir después) |
| Expediente | Adjuntar PDF/XML por movimiento | Sí (adjuntos locales/mock) |
| Reportes | Analítico por partida, por momento, por proveedor | Sí (export CSV/Excel mock) |
| Usuarios/roles | Capturista, autorizador, consulta, admin | Fase 2 (mock de roles en front) |
| Calendarización | Mensual/trimestral | Posterior |
| Armonización CONAC completa | Estados financieros oficiales | Fuera de MVP |
| Multi-ejercicio / cierre | Cierre anual, remanentes | Posterior |
| Ingresos | Estimado–recaudado | Fuera de MVP |

### 2.4 Alineación con el brief del usuario (3 bloques)

El usuario define tres bloques tipo Excel, de lo general a lo particular:

| Bloque UI | Columnas núcleo pedidas | Equivalente dominio |
|-----------|-------------------------|---------------------|
| **1 — Autorizado** | Presupuesto Autorizado | Techo / partida (más columnas auxiliares abajo) |
| **2 — Compromiso** | Compromiso, Comprometido | Documento de compromiso + monto comprometido |
| **3 — Detalle de gasto** | Devengado, Ejercido, Pagado | Líneas con factura/CLC/pago |

Jerarquía de navegación propuesta:

```text
Bloque 1 (partida / clave)
   └── selecciona fila → filtra Bloque 2 (compromisos de esa partida)
         └── selecciona fila → filtra Bloque 3 (movimientos/documentos de ese compromiso)
```

Siempre debe verse en cabecera o panel de totales: **Autorizado / Modificado / Comprometido / Devengado / Ejercido / Pagado / Disponible**.

### 2.5 Decisiones de dominio cerradas (2026-08-27)

| ID | Decisión | Acuerdo |
|----|----------|---------|
| D4 | Clave presupuestal | **Estructura CONAC** (segmentos clasificadores), no código interno suelto. |
| D2 | Pago con CLC vs pago directo | **Ambos modos** disponibles desde el MVP (configurables). Más adelante se consultará cuál prevalece como default operativo; hasta entonces ninguno se elimina. |

---

## 3. Actores y supuestos

### Actores (MVP)

| Actor | Necesidad principal |
|-------|---------------------|
| Capturista presupuestal | Alta de partidas, compromisos y documentos de gasto |
| Autorizador / jefe de área | Revisar disponibilidad y aprobar compromisos/pagos (UI con estados) |
| Consulta / auditoría | Solo lectura, filtros y exportación |
| Administrador | Catálogos, usuarios (fase 2), ejercicio fiscal |

### Supuestos de entorno

- Este workspace de incubadora es **solo planificación** (plan maestro). Desarrollo = proyecto **extraído** a otro agente/carpeta raíz.
- En producción/dev del servidor compartido, SGP y `Sistema_Gestion_Oficios` pueden coexistir → **puertos, nombres Docker, BD y paths de proxy distintos**.
- Cliente: navegador moderno; uso intensivo de tablas.
- Moneda: MXN (`es-MX`).
- Ejercicio fiscal anual como filtro global.

### Portabilidad de rutas (obligatorio en el repo de producto)

| Prohibido en artefactos versionados | Obligatorio |
|-------------------------------------|-------------|
| Rutas absolutas de máquina (`D:\CODE\...`, `/home/usuario/...`) | Raíz del repo vía `__file__` / `Path`, config del job o cwd del proyecto |
| Anclar lógica a un path padre fijo fuera del repo | Rutas **relativas** al repo (`catalogos/...`, `data/...`) |
| Asumir que Oficios está siempre en `D:\CODE\...` | Resolver referencia Oficios solo en **dev local** vía env documentada (ej. `SGO_REF_DIR`) o convención de carpeta hermana, **sin** commitear la ruta del equipo |

Cadena de resolución sugerida (implementación fuera de incubadora): config explícita → relativo al archivo que referencia → variable de entorno opcional → fallback documentado con WARN.  
Ejemplo de documentación en `.env.example` (sin valor de máquina real): `SGO_REF_DIR=` vacío = “no consultar Oficios”; el desarrollador la apunta en su entorno local si quiere contrastar patrones.

### Consulta a Oficios (cuándo y dónde)

- [ ] **En el agente de desarrollo** (tras extraer SGP), con Oficios visible en el disco local del equipo, contrastar stack/puertos/auth/layout **en solo lectura** y volcar hallazgos a §5.3 de este plan (o al plan ya copiado en el repo de producto).
- [ ] La incubadora **no** requiere montar ni clonar Oficios para dar por válido el plan de dominio/UI.

---

## 4. Alcance por fases

### Fase 0 — Planificación (incubadora) — en curso

- Investigación de dominio.
- Modelo de 3 bloques + columnas.
- Contratos de datos mock.
- Criterios de aceptación frontend.

### Fase 1 — Frontend only (MVP visual interactivo)

Entregable: app front con **datos mock** (JSON/TS en cliente o MSW), sin backend real.

- Pantalla principal de ejecución presupuestal (3 bloques).
- CRUD visual de partidas, compromisos y movimientos.
- Totales y disponible calculados en cliente.
- Filtros por ejercicio, UR, partida, proveedor, fechas.
- Estados visuales (borrador / autorizado / anulado).
- Exportación CSV de la vista actual.
- Responsive usable en desktop (prioridad) y tablet.

### Fase 2 — Backend + persistencia

- API, BD, migraciones, auth alineada a Oficios (tras consulta).
- Reglas de sobregiro en servidor.
- Adjuntos en almacenamiento.
- Auditoría de cambios.

### Fase 3 — Madurez operativa

- Roles finos, reportes CONAC-lite, multi-ejercicio, adecuaciones avanzadas, notificaciones.

### Fuera de alcance inicial (explícito)

Contabilidad armonizada completa, ingresos, nómina, compras end-to-end, banca, timbrado SAT.

---

## 5. Stack y decisión técnica

### 5.1 Política respecto a Oficios

| Regla | Detalle |
|-------|---------|
| Alcance | Solo **referencia de consulta** para replicar lo útil (auth, layout, Docker, scripts, convenciones). |
| Prohibido | Modificar cualquier archivo de `Sistema_Gestion_Oficios`. |
| Coexistencia | Puertos host, nombres de contenedor, DB name, volúmenes y reverse-proxy paths distintos. |
| Dónde consultar | En el **equipo local / agente de desarrollo** tras extraer SGP; **no** es dependencia de la incubadora cloud. |
| Cómo referenciar | Nombre del proyecto + env opcional (`SGO_REF_DIR`); **nunca** hardcodear `D:\CODE\...` en el repo de SGP. |

### 5.2 Propuesta de stack (provisional hasta contrastar Oficios en desarrollo)

Si Oficios usa **React + Vite + FastAPI + PostgreSQL** (patrón frecuente), SGP debería **espejar** ese stack con puertos distintos. Hasta confirmar en el agente de desarrollo:

| Capa | Propuesta provisional | Alternativa |
|------|----------------------|-------------|
| Frontend | React + TypeScript + Vite | Next.js solo si Oficios ya lo usa |
| UI tablas | TanStack Table + CSS propio (grid estilo hoja) | AG Grid Community si se necesita Excel-like avanzado |
| Estado cliente (fase 1) | Zustand o Context + reducers | — |
| Mock API | MSW o módulos `src/mocks/` | — |
| Backend (fase 2) | FastAPI + SQLAlchemy/SQLModel | El mismo que Oficios |
| BD (fase 2) | PostgreSQL (DB `sgp` distinta de Oficios) | — |
| Contenedores | Docker Compose propio | Nombres `sgp-*` |

### 5.3 Matriz de puertos (plantilla — completar al consultar Oficios en local)

| Servicio | Oficios (rellenar en desarrollo) | SGP propuesto (evitar colisión) |
|----------|----------------------------------|----------------------------------|
| Frontend dev | _(pendiente de inventario local)_ | `5174` (si Oficios usa 5173) |
| Backend API | _(pendiente)_ | `8001` (si Oficios usa 8000) |
| PostgreSQL host | _(pendiente)_ | `5433` (si Oficios usa 5432) |
| Proxy / Caddy path | _(pendiente)_ | `/sgp/` o host virtual distinto |

Variables en `.env.example` del repo de producto: solo nombres y ejemplos genéricos; **sin** rutas absolutas de un disco concreto.

### 5.4 Qué reutilizar de Oficios (checklist — agente de desarrollo)

Con Oficios abierto en solo lectura en la máquina donde se desarrolla:

- [ ] Leer `docker-compose`, `.env.example`, README: puertos y servicios.
- [ ] Auth/sesión/JWT/cookies: reutilizar **enfoque**, no compartir secretos.
- [ ] Layout shell (sidebar, topbar, tipografía): adaptar marca SGP.
- [ ] Componentes de tabla, modales, toasts, formularios.
- [ ] Scripts de arranque Windows/Linux (rutas relativas / env).
- [ ] Convención de logs y errores API.
- [ ] Política CORS y orígenes permitidos (añadir origen SGP).

### 5.5 Nota sobre la incubadora y rutas locales del equipo

La mención `D:\CODE\Sistema_Gestion_Oficios` es **contexto del equipo del usuario** (dónde suele tener el repo hermano), no una ruta del producto ni un requisito de montaje en cloud.  
Este entorno de incubación **no implementa** ni necesita acceder a ese disco: el handoff es el plan; la consulta a Oficios ocurre al desarrollar SGP en otro workspace.

---

## 6. Arquitectura y flujo UI

### 6.1 Diagrama de navegación de bloques

```text
┌─────────────────────────────────────────────────────────────┐
│  Cabecera: Ejercicio | Unidad | Búsqueda | Totales globales │
├───────────────────────────────┬─────────────────────────────┤
│  BLOQUE 1 — Autorizado        │  Panel resumen partida      │
│  (partidas / claves)          │  Autorizado / Disp. / %     │
├───────────────────────────────┴─────────────────────────────┤
│  BLOQUE 2 — Compromisos (filtrado por fila B1 seleccionada) │
├─────────────────────────────────────────────────────────────┤
│  BLOQUE 3 — Devengado / Ejercido / Pagado (filtrado por B2) │
└─────────────────────────────────────────────────────────────┘
```

Comportamiento:

1. Al cargar: Bloque 1 con todas las partidas del ejercicio; Bloques 2 y 3 vacíos o con mensaje “Seleccione una partida”.
2. Clic en fila B1 → carga compromisos de esa partida en B2; limpia B3.
3. Clic en fila B2 → carga detalle de gasto en B3.
4. Doble clic o botón “Editar” → drawer/modal de formulario sin salir de la vista maestra.
5. Alturas de bloques redimensionables (splitters) para simular Excel.

### 6.2 Módulos lógicos (repo de producto, orientativo)

```text
Sistema_Gestion_Presupuestal/
├── .env.example
├── README.md
├── docker-compose.yml          # fase 2
├── frontend/
│   ├── package.json
│   ├── vite.config.ts
│   ├── index.html
│   └── src/
│       ├── main.tsx
│       ├── App.tsx
│       ├── styles/
│       ├── components/
│       │   ├── layout/
│       │   ├── budget/
│       │   │   ├── BlockAuthorized.tsx      # Bloque 1
│       │   │   ├── BlockCommitments.tsx     # Bloque 2
│       │   │   ├── BlockExecution.tsx       # Bloque 3
│       │   │   ├── BudgetTotalsBar.tsx
│       │   │   └── SplitPanels.tsx
│       │   └── ui/
│       ├── pages/
│       │   ├── ExecutionPage.tsx            # pantalla principal
│       │   ├── CatalogsPage.tsx
│       │   └── ReportsPage.tsx
│       ├── domain/
│       │   ├── types.ts
│       │   ├── calculations.ts              # disponible, sumas, %
│       │   └── validators.ts
│       ├── mocks/
│       │   └── seed.ts
│       └── services/                        # fase 2: clientes HTTP
└── backend/                                 # fase 2
    └── app/
```

---

## 7. Modelo de datos y contratos (frontend → futuro backend)

### 7.1 Entidades

#### `EjercicioFiscal`

| Campo | Tipo | Notas |
|-------|------|-------|
| id | string/uuid | |
| anio | number | ej. 2026 |
| estado | enum | abierto / cerrado |
| moneda | string | MXN |

#### `PartidaPresupuestal` (Bloque 1)

La **clave** sigue estructura **CONAC** (armonización presupuestal). Se almacena la clave completa **y** sus segmentos para filtros/reportes. Longitudes exactas por segmento se parametrizan por entidad (plantilla editable); el MVP trae una plantilla típica documentada abajo.

| Campo | Tipo | Visible B1 | Editable | Notas |
|-------|------|------------|----------|-------|
| id | uuid | no | — | PK |
| ejercicioId | uuid | filtro | no | |
| claveCompleta | string | sí (columna Clave) | sí | Concatenación CONAC validada |
| segReramo / segUR | string | opcional columnas | sí | Clasificación administrativa (ajustar nombres a plantilla de la entidad) |
| segFuncion / segSubfuncion / segActividad | string | opcional | sí | Clasificación funcional |
| segPrograma / segProyecto | string | opcional | sí | Programática (si aplica) |
| segObjetoGasto | string | sí recomendado | sí | Capítulo/concepto/partida genérica-específica |
| segTipoGasto | string | opcional | sí | |
| segFuenteFinanciamiento | string | sí | sí | |
| segEntidadFederativa / segRegional | string | opcional | sí | Geográfica si aplica |
| nombre | string | sí | sí | Descripción de la partida |
| unidadResponsable | string | sí | sí | UR / área (puede derivarse del segmento UR) |
| presupuestoAutorizado | decimal(14,2) | **sí (núcleo)** | sí | Techo inicial |
| ampliaciones | decimal(14,2) | sí | vía adecuaciones | Default 0 |
| reducciones | decimal(14,2) | sí | vía adecuaciones | Default 0 |
| presupuestoModificado | decimal(14,2) | sí | calculado | autorizado+amp−red |
| totalComprometido | decimal(14,2) | sí | calculado | Σ B2 |
| totalDevengado | decimal(14,2) | sí | calculado | Σ B3.devengado |
| totalEjercido | decimal(14,2) | sí | calculado | Σ B3.ejercido |
| totalPagado | decimal(14,2) | sí | calculado | Σ B3.pagado |
| disponible | decimal(14,2) | sí | calculado | modificado − comprometido |
| porcentajeEjercido | number | sí | calculado | pagado/modificado×100 |
| estatus | enum | sí | sí | activa / congelada / cerrada |
| notas | string | opcional | sí | |

**UI de captura de clave CONAC:** editor por segmentos (inputs encadenados) + vista previa `claveCompleta`; rechazo si falta segmento obligatorio de la plantilla activa.

**Plantilla CONAC MVP (ajustable, no hardcode cerrada en lógica de negocio):** archivo de config `catalogos/plantilla_clave_conac.json` (relativo al repo) con lista ordenada de segmentos `{ id, etiqueta, longitud, obligatorio, catalogoRef? }`. El código **descubre** la plantilla; no asume un único layout fijo sin config.

#### `Compromiso` (Bloque 2)

| Campo | Tipo | Visible B2 | Notas |
|-------|------|------------|-------|
| id | uuid | no | |
| partidaId | uuid | no | FK → Bloque 1 |
| folioCompromiso | string | **Compromiso** | Folio/contrato/OC |
| concepto | string | sí | |
| proveedor | string | sí | RFC opcional aparte |
| rfcProveedor | string | opcional | |
| fechaCompromiso | date | sí | |
| montoComprometido | decimal(14,2) | **Comprometido** | |
| montoDevengado | decimal | calculado | Σ hijos |
| montoEjercido | decimal | calculado | |
| montoPagado | decimal | calculado | |
| saldoPorDevengar | decimal | calculado | comprometido − devengado |
| estatus | enum | sí | borrador / vigente / liquidado / cancelado |
| documentoUrl | string | icono | Adjunto mock |

#### `MovimientoGasto` (Bloque 3)

| Campo | Tipo | Columna UI | Notas |
|-------|------|------------|-------|
| id | uuid | | |
| compromisoId | uuid | | FK → B2 |
| partidaId | uuid | denormalizado | Facilita reportes |
| folioDocumento | string | Folio | Factura / CLC / pago |
| tipoDocumento | enum | Tipo | factura, recepcion, clc, pago, pago_directo, nota_credito |
| modoRegistro | enum | Modo | `cadena_clc` \| `pago_directo` (ver §7.2.1) |
| fecha | date | Fecha | |
| conceptoDetalle | string | Concepto | |
| montoDevengado | decimal | **Devengado** | 0 si no aplica |
| montoEjercido | decimal | **Ejercido** | |
| montoPagado | decimal | **Pagado** | |
| formaPago | string | opcional | SPEI, cheque, … |
| referenciaBancaria | string | opcional | |
| estatus | enum | | registrado / autorizado / anulado |
| adjuntos | list | iconos | PDF/XML mock |
| capturadoPor | string | auditoría UI | |

#### `ConfiguracionEjecucion` (global / por ejercicio)

| Campo | Tipo | Default MVP | Notas |
|-------|------|-------------|-------|
| modosPagoHabilitados | list | `["cadena_clc","pago_directo"]` | Ambos activos hasta decisión posterior |
| modoPagoPredeterminado | enum | `cadena_clc` | Default UI; no elimina el otro modo |
| permitirPagoDirecto | bool | `true` | Atajo; debe reflejar la lista anterior |
| plantillaClaveConacRef | string | ruta relativa config | |

### 7.2 Reglas de cálculo (cliente y servidor deben coincidir)

```text
modificado     = autorizado + ampliaciones - reducciones
disponible     = modificado - sum(compromisos.vigentes.montoComprometido)
# Política MVP: los cancelados no cuentan; los liquidado sí (ya comprometieron históricamente)
# Alternativa a documentar si negocio prefiere: disponible = modificado - max(comprometido, ejercido)

sumas B1       = agregados desde B2/B3 hijos
validación     = al crear/editar compromiso: monto <= disponible + monto_previo_si_edicion
```

#### 7.2.1 Modos de registro en Bloque 3 (ambos habilitados)

**Acuerdo (D2):** implementar **los dos** modos; más adelante se consultará cuál prevalece como default institucional. Hasta entonces, el usuario elige el modo al capturar (y hay default UI = `cadena_clc`).

| Modo | Flujo | Validaciones |
|------|-------|--------------|
| `cadena_clc` (estricto) | Factura/recepción (devengado) → CLC (ejercido) → pago (pagado), con pasos parciales permitidos | `devengado ≤ comprometido`; `ejercido ≤ devengado`; `pagado ≤ ejercido` (±0.01) |
| `pago_directo` | Un movimiento puede registrar pago sin CLC previa; al autorizar, el sistema **refleja** montos en cascada según política de asiento | Política MVP: al registrar `pago_directo` por monto M, se imputa `devengado+=M`, `ejercido+=M`, `pagado+=M` en el mismo documento (o campos explícitos iguales), sin superar el saldo del compromiso |

Reglas UI:

- Selector **Modo de registro** en el formulario de B3 (y badge en la fila).
- Si `permitirPagoDirecto=false` en config futura, ocultar/deshabilitar el modo (flag listo; **hoy ambos on**).
- Reportes deben poder filtrar por `modoRegistro` para comparar uso de cada vía (ayuda a decidir cuál prevalece).

Error adicional:

| Código | Caso | Mensaje UI |
|--------|------|------------|
| SGP-006 | Modo deshabilitado en config | “Este modo de registro no está habilitado.” |

### 7.3 Contratos de error (fase 2; simular en UI fase 1)

| Código | Caso | Mensaje UI |
|--------|------|------------|
| SGP-001 | Sobregiro compromiso | “El monto excede el disponible de la partida.” |
| SGP-002 | Devengo > compromiso | “El devengado supera el comprometido.” |
| SGP-003 | Pago > ejercido | “El pagado supera el ejercido.” |
| SGP-004 | Partida congelada | “La partida no admite nuevos movimientos.” |
| SGP-005 | Ejercicio cerrado | “El ejercicio fiscal está cerrado.” |
| SGP-006 | Modo de pago deshabilitado | “Este modo de registro no está habilitado.” |

---

## 8. Pantallas y especificación de columnas (fase frontend)

### 8.1 Pantalla: Ejecución presupuestal (principal)

**Una sola composición de trabajo** (no dashboard de widgets): tres tablas + barra de totales.

#### Barra superior

- Selector ejercicio fiscal.
- Filtro texto (clave, nombre, proveedor).
- Botones: Nueva partida | Nueva adecuación | Exportar | (fase 2) Importar CSV.
- Chips de totales: Autorizado | Modificado | Comprometido | Disponible | Pagado.

#### Bloque 1 — columnas sugeridas (orden)

1. Clave completa CONAC  
2. Nombre / concepto de partida  
3. UR (segmento / etiqueta)  
4. Objeto del gasto (segmento)  
5. Fuente de financiamiento  
6. **Presupuesto autorizado** (núcleo)  
7. Ampliaciones  
8. Reducciones  
9. Modificado (calc)  
10. Comprometido (calc)  
11. Disponible (calc, resaltar en rojo si < 0 o < umbral)  
12. % pagado  
13. Estatus  

*(Columnas de segmentos adicionales: ocultables/configurables; no saturar la vista por defecto.)*
#### Bloque 2 — columnas sugeridas

1. Folio compromiso (**Compromiso**)  
2. Concepto  
3. Proveedor  
4. Fecha  
5. **Monto comprometido** (**Comprometido**)  
6. Devengado acum.  
7. Pagado acum.  
8. Saldo por devengar  
9. Estatus  
10. Adjunto  

#### Bloque 3 — columnas sugeridas

1. Fecha  
2. Folio documento  
3. Tipo  
4. **Modo** (`cadena_clc` / `pago_directo`)  
5. Concepto detalle  
6. **Devengado**  
7. **Ejercido**  
8. **Pagado**  
9. Forma de pago  
10. Adjuntos  
11. Estatus  

### 8.2 Pantallas secundarias (fase 1 mock)

| Pantalla | Propósito |
|----------|-----------|
| Catálogos | UR, fuentes, proveedores (CRUD simple) |
| Adecuaciones | Lista de ampliaciones/reducciones/transferencias con impacto en B1 |
| Reportes | Vista previa: ejecución por partida; botones export |
| Login | Mock (o omitir hasta alinear con Oficios) |

### 8.3 Interacciones celda / fila

| Acción | Comportamiento |
|--------|----------------|
| Clic fila | Selección y filtro cascada |
| Enter / F2 | Edición inline de campos editables (montos, textos) |
| Escape | Cancelar edición |
| Delete (con confirmación) | Soft-delete / anular según estatus |
| Pegar desde Excel | Fase posterior; documentar como mejora |
| Ordenar columnas | Clic en encabezado |
| Congelar columnas clave | Clave y folio fijos a la izquierda |

### 8.4 Formato visual de montos

- Alineación derecha, 2 decimales, separador miles `es-MX`.
- Disponible < 0 → estilo peligro.
- Disponible entre 0 y 10% del modificado → advertencia.
- Filas anuladas → texto atenuado / tachado suave.

---

## 9. Datos mock mínimos (semilla de prueba)

Escenario demostrable:

1. Partida `2026-1000-3310` “Materiales de oficina” — autorizado $100,000.  
2. Compromiso C-001 proveedor Papelería X — $40,000.  
3. Factura F-100 — devengado $15,000; CLC — ejercido $15,000; pago P-1 — pagado $10,000 (parcial).  
4. Segunda partida con disponible 0 para probar bloqueo de sobregiro en UI.

Criterio: al abrir la app, en ≤ 3 clics se ve la cascada B1→B2→B3 con totales coherentes.

---

## 10. Criterios de aceptación — Fase 1 (frontend)

### Definition of Done — Fase 1

- [ ] Existe app front arrancable con comando documentado (`npm install` + `npm run dev`) en el **repo de producto** (fuera de incubadora).
- [ ] Puerto de desarrollo **no** coincide con el de Oficios (tabla sección 5.3 completada).
- [ ] Tres bloques visibles; selección B1 filtra B2; selección B2 filtra B3.
- [ ] Columna Presupuesto Autorizado en B1; Compromiso + Comprometido en B2; Devengado/Ejercido/Pagado en B3.
- [ ] Captura de **clave CONAC por segmentos** + `claveCompleta` validada contra plantilla JSON relativa.
- [ ] Ambos modos de registro en B3 (`cadena_clc` y `pago_directo`) operativos; default UI `cadena_clc`.
- [ ] Totales y disponible se recalculan al editar mocks.
- [ ] Intento de compromiso > disponible muestra error SGP-001 en UI.
- [ ] Alta/edición/anulación de partida, compromiso y movimiento desde la UI.
- [ ] Export CSV de partidas del ejercicio filtrado.
- [ ] Sin rutas absolutas de máquina en configs versionadas.
- [ ] README del producto describe arranque y relación “no tocar Oficios”.

### Criterios de aceptación — Fase 2 (backend) — anticipo

- [ ] Persistencia real; mismas reglas de validación en servidor.
- [ ] DB y puertos aislados de Oficios.
- [ ] Auth alineada (patrón Oficios) sin compartir secretos.
- [ ] Adjuntos almacenados fuera del repo (volumen/ruta configurable por env).
- [ ] Pruebas API de sobregiro y cascada de montos en verde.

---

## 11. Orden de implementación (fuera de incubadora)

### 11.1 Extracción

1. Copiar/extraer solo este plan (carpeta del proyecto) a un workspace nuevo cuya raíz sea `Sistema_Gestion_Presupuestal/` (u otro nombre de carpeta local; el código no debe depender del path absoluto).  
2. Abrir sesión de **implementación** en ese workspace (sin regla de incubadora).  
3. En esa máquina, consultar Oficios en solo lectura (ruta local del equipo o `SGO_REF_DIR`) y completar §5.3.

### 11.2 Checklist Fase 1 — Frontend

- [ ] Scaffold Vite React TS
  - [ ] Estructura de carpetas según §6.2
  - [ ] `.env.example` con `VITE_DEV_PORT` / proxy
  - [ ] ESLint/Prettier según convención Oficios si aplica
- [ ] Dominio
  - [ ] `types.ts` con entidades §7.1 (incl. segmentos CONAC y `modoRegistro`)
  - [ ] `calculations.ts` con pruebas unitarias de disponible y cascada
  - [ ] `validators.ts` con SGP-001…006
  - [ ] Plantilla `catalogos/plantilla_clave_conac.json` (relativa) + parser tolerante
  - [ ] Config mock `modosPagoHabilitados` con ambos modos
- [ ] Mock seed §9 (incluir al menos un movimiento `cadena_clc` y uno `pago_directo`)
- [ ] Layout shell (inspirado en Oficios cuando esté disponible, marca SGP)
- [ ] `BudgetTotalsBar`
- [ ] `BlockAuthorized` + selección + editor clave CONAC
- [ ] `BlockCommitments` + filtro por partida
- [ ] `BlockExecution` + filtro por compromiso + selector de modo
- [ ] Splitters / alturas
- [ ] Formularios modal crear/editar
- [ ] Anulación con confirmación
- [ ] Filtros globales (incl. filtro por modo de registro en reportes)
- [ ] Export CSV
- [ ] Página catálogos mínima (incl. segmentos/catálogos CONAC mock)
- [ ] Página reportes mínima (tabla + export)
- [ ] Prueba manual E2E del flujo semilla (guion §12)
- [ ] Ajustes de UX tras revisión de columnas con el usuario

### 11.3 Checklist Fase 2 — Backend (después de congelar UI)

- [ ] Scaffold API espejando Oficios (sin copiar secretos)
- [ ] Modelos ORM + migraciones
- [ ] Endpoints CRUD partidas / compromisos / movimientos / adecuaciones
- [ ] Validaciones servidor idénticas al front
- [ ] Auth
- [ ] Adjuntos
- [ ] Docker Compose con puertos documentados
- [ ] Sustituir mocks por API
- [ ] Suite de tests
- [ ] Smoke E2E en el mismo servidor que Oficios (ambos up)

---

## 12. Verificación

### Guion manual mínimo (Fase 1)

1. Arrancar front; abrir pantalla Ejecución.  
2. Verificar partida materiales $100,000 y disponible coherente.  
3. Seleccionar partida → ver C-001 $40,000.  
4. Seleccionar C-001 → ver factura/CLC/pago parcial.  
5. Intentar nuevo compromiso de $70,000 → debe fallar (disponible 60,000).  
6. Crear compromiso $5,000 → disponible baja a 55,000.  
7. En modo `cadena_clc`, registrar pago que exceda ejercido → error.  
8. En modo `pago_directo`, registrar pago M y verificar que Devengado/Ejercido/Pagado reflejan M sin CLC previa.  
9. Abrir editor de clave CONAC: segmentos incompletos → rechazo; completos → `claveCompleta` coherente.  
10. Exportar CSV y abrir en hoja de cálculo.

### Pruebas automáticas sugeridas

| Tipo | Qué |
|------|-----|
| Unit | `disponible`, cascada montos, redondeo 2 decimales |
| Component | Selección B1 limpia B3 |
| E2E (posterior) | Playwright: guion §12 |

---

## 13. Seguridad y cumplimiento

- No versionar secretos; `.env` en `.gitignore`.
- Roles: en MVP front mock; en backend RBAC (lectura / captura / autorización / admin).
- Auditoría: quién creó/modificó montos (campos + log fase 2).
- Adjuntos: validar extensión/tamaño; no ejecutar contenido.
- Cumplimiento CONAC: el MVP **se inspira** en momentos del gasto pero **no** declara certificación oficial de armonización contable.
- Convivencia con Oficios: orígenes CORS explícitos; no reutilizar la misma cookie `Path=/` de forma que una app invalide la otra (definir `Path` o nombres de cookie prefijados `sgp_` / `sgo_`).

---

## 14. Riesgos

| Riesgo | Impacto | Mitigación |
|--------|---------|------------|
| Oficios aún no inventariado en el workspace de desarrollo | Posible colisión de puertos al desplegar juntos | Completar §5.3 en el agente de desarrollo (solo lectura); no hardcodear ruta de máquina |
| Ambigüedad “Compromiso” vs “Comprometido” | Columnas confusas | Folio = Compromiso; monto = Comprometido (§7.1) |
| Alcance CONAC creep (estados financieros oficiales) | Retraso | Clave CONAC sí; pólizas/estados oficiales fuera de MVP (§1) |
| Dos modos de pago simultáneos | Complejidad UX / auditoría | Ambos on + default `cadena_clc` + filtro reportes (§7.2.1); prevalente pendiente |
| Edición tipo Excel compleja | UX incompleta | Empezar con selección + modal; inline solo montos clave |
| Doble fuente de verdad front/back | Inconsistencias | Misma lib de reglas o contratos compartidos en monorepo |

---

## 15. Decisiones: cerradas y pendientes

### Cerradas (2026-08-27)

| # | Decisión | Acuerdo |
|---|----------|---------|
| D4 | Clave presupuestal | **CONAC** por segmentos + `claveCompleta`; plantilla JSON relativa configurable |
| D2 | Pago CLC vs directo | **Ambos modos** habilitados; default UI `cadena_clc`; prevalente institucional **pendiente de consulta posterior** |

### Pendientes

| # | Decisión | Opciones | Criterio de cierre |
|---|----------|----------|--------------------|
| D1 | Stack exacto | Espejo Oficios vs provisional §5.2 | Tras consultar Oficios **en el agente de desarrollo** |
| D2b | Modo de pago **prevalente** (default institucional definitivo) | `cadena_clc` / `pago_directo` / seguir dual | Consulta operativa posterior; no quitar el otro modo sin acuerdo |
| D3 | Fórmula de disponible | modificado−comprometido vs otras | Contador/área usuaria |
| D5 | ¿Auth compartida SSO con Oficios o login separado? | Separado MVP / SSO después | Seguridad y operación |
| D6 | Longitudes/orden exactos de segmentos CONAC de la entidad | Plantilla MVP vs oficial de la dependencia | Entregar catálogo real o confirmar plantilla provisional |

---

## 16. Extracción y continuidad

1. Este archivo es la fuente de verdad de **planificación** en incubadora.  
2. **Extraer** `Sistema_Gestion_Presupuestal/` (con este plan) a un workspace de producto independiente (otra carpeta/agente). La raíz del producto puede vivir en cualquier unidad/carpeta del equipo; **nada del código debe depender** de dónde esté clonado.  
3. En ese agente de desarrollo: consultar Oficios en solo lectura (ruta local del equipo o `SGO_REF_DIR`), completar §5.3, e implementar **Fase 1 frontend**.  
4. Actualizar este mismo `Sistema_Gestion_Presupuestal_Plan.md` **dentro del repo de producto** cuando cambien decisiones.  
5. Crear `Indice.md` del producto en el bootstrap de implementación.

### Checklist de completitud del plan (handoff)

- [x] Objetivo y no-objetivos  
- [x] Investigación de dominio con referencias  
- [x] Actores y supuestos  
- [x] Portabilidad de rutas (sin paths absolutos de máquina en el producto)  
- [x] Fases y MVP  
- [x] Stack provisional + política Oficios (consulta en desarrollo, no en incubadora)  
- [x] Arquitectura UI 3 bloques  
- [x] Contratos de datos y validaciones  
- [x] Columnas por bloque  
- [x] Criterios de aceptación medibles  
- [x] Orden de implementación anidado  
- [x] Verificación  
- [x] Riesgos y decisiones (D2/D4 cerradas)  
- [ ] Puertos reales de Oficios inventariados (**en el agente de desarrollo**, §5.3)  

---

## 17. Resumen ejecutivo para el chat / stakeholders

El **Sistema de Gestión Presupuestal** se planifica aquí y se **desarrolla fuera** de la incubadora. Tres bloques en cascada, clave CONAC, modos `cadena_clc` + `pago_directo`. Oficios es referencia local del equipo (solo lectura); no se monta en cloud ni se graban rutas `D:\...` en el repo. Stack/puertos se cierran al implementar junto a Oficios en el workspace de producto.
