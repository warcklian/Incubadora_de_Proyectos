# Plan maestro — Incubadora de Proyectos

**Última actualización:** 2026-04-17

## Objetivo

Usar esta carpeta como **contenedor de incubación**: cada idea de producto puede tener una subcarpeta bajo `proyectos/` con su plan maestro propio como artefacto central, pensada para **extraerse** y abrirse como workspace **independiente** donde sí ocurre el desarrollo. En este workspace de incubación, por defecto se crea y mantiene **solo** `*_Plan.md` por proyecto. Los `*_Plan.md` deben tender a **muy alto detalle** (seguimiento de avance, criterios medibles, tablas y checklists donde aporten), según el **estándar de profundidad** descrito más abajo en este documento, **adaptado al dominio y riesgo** de cada idea. Cada proyecto bajo `proyectos/` es **independiente**: no se prescribe imitar por nombre o ruta a otra carpeta del repositorio.

## Qué es y qué no es esta incubadora

**Es:** un lugar solo para **planear** y para **crear o modificar** el plan maestro `*_Plan.md` de cada proyecto con instrucciones detalladas (tareas, checklists, criterios). También sirve para **proyectos ya desarrollados o a medias** que **copies o muevas** a `proyectos/<NombreCarpeta>/`: el agente con la misma regla puede **analizar** el código, **proponer mejoras** y **preguntarte** por cada línea de cambio o característica nueva, volcando acuerdos solo en el plan maestro (no implementación aquí). La regla `.cursor/rules/incubadora-arquitecto.mdc` cubre esa fase de diseño y redacción, no la ejecución del código de producto. Puedes referirte a ese rol como **ingeniero planificador**, **arquitecto**, o en contexto **ingeniero de incubación** / **arquitecto de incubación**: en todos los casos es solo planificación.

**No es:** el sitio donde se **ejecuta** el plan de implementación ni donde se hace el desarrollo productivo “siguiendo el plan” como trabajo principal. Eso se hace en **otra instancia** del editor, en otro repositorio o carpeta copiada, con el proyecto **aislado** de esta incubadora y del resto de proyectos. Aquí no se sustituye el flujo de desarrollo del workspace del producto.

El archivo `proyectos/<NombreCarpeta>/<NombreProyecto>_Plan.md` es **especificación y checklist** para quien implemente **fuera**. Debe poder usarse en **otra instancia del editor u otro equipo** como **fuente principal de verdad** para implementar sin depender del historial del chat donde se incubó. Si el plan cambia durante el desarrollo real, lo habitual es actualizar ese documento en el **workspace del proyecto ya extraído**, no depender de seguir editando la incubadora como paso obligatorio del día a día.

## Nivel de detalle del `*_Plan.md` (handoff)

**Objetivo de calidad:** los planes de desarrollo deben ser **siempre muy detallados**: no bastan un objetivo y una lista de fases por encima; hace falta suficiente **concreción** para que quien desarrolle **fuera** de la incubadora tenga **decisiones, límites, criterios de éxito y orden de trabajo** documentados en el propio plan.

**Qué distingue un plan “listo para extraer” de un borrador:**

| Borrador (debe seguir creciendo en la incubadora) | Plan listo para handoff |
|---------------------------------------------------|-------------------------|
| Stack “por definir” sin criterio ni plazo para cerrarlo | Stack **elegido** o **acotado** (opciones descartadas y por qué), versiones objetivo cuando aplique |
| Criterios de aceptación vagos (“que funcione bien”) | **Criterios medibles** por fase o por historia (tiempos, formatos, casos borde, “hecho” definido) |
| Solo épicas sin desglose | **Tareas anidadas** con dependencias y orden sugerido de implementación |
| Sin contrato de entradas/salidas | **Contratos** explícitos: formatos, rutas, límites (tamaño, resolución, errores esperados) |
| Sin pruebas | **Estrategia de verificación**: pruebas automáticas, manuales o conjunto de datos/casos de prueba mínimos |

Puede existir una **fase inicial** de incubación con huecos siempre que el plan **marque claramente** qué está `(pendiente de decisión)` y exista un **ítem de planificación** para cerrarlo antes de considerar la extracción; no se trata de rellenar con humo, sino de **no confundir** un borrador con un entregable de handoff.

### Secciones que debe cubrir un plan maestro muy detallado

Ajustar títulos al dominio del producto; la **sustancia** debe aparecer aunque el proyecto sea pequeño.

1. **Contexto y objetivo:** problema, valor entregado, **no-objetivos** (qué queda explícitamente fuera).
2. **Usuarios o actores** (si aplica) y supuestos de entorno (SO, hardware, red, permisos).
3. **Alcance por fases** con **MVP** acotado: qué se entrega primero y qué no.
4. **Decisiones de diseño y stack:** lenguajes, frameworks, servicios, almacenamiento; decisiones **aún abiertas** listadas con impacto.
5. **Arquitectura o flujo:** módulos, flujo de datos, puntos de integración; diagramas en el mismo plan si ayudan (texto o descripción estructurada).
6. **Contratos y datos:** entradas/salidas, esquemas, formatos de archivo, APIs internas o externas, límites y validaciones.
7. **Criterios de aceptación y Definition of Done** por fase o por entrega, **medibles** donde sea posible.
8. **Orden de implementación:** secuencia recomendada, dependencias entre tareas, riesgos de bloqueo.
9. **Pruebas y calidad:** qué se prueba cómo (automático, manual, regresión), datos o fixtures mínimos.
10. **Seguridad, privacidad, cumplimiento** cuando aplique (datos personales, secretos, uso aceptable).
11. **Extracción y continuidad:** cómo abrir el proyecto en otro workspace, qué documentos copiar, convención de actualización del plan en el repo de producto.
12. **Checklist de completitud del plan:** verificación de que no quedan bloques críticos sin especificar antes de extraer.

**Artefacto por defecto en incubación:**

- `proyectos/<NombreCarpeta>/<NombreProyecto>_Plan.md` como único entregable.  
- Cualquier otro documento adicional solo se crea si el usuario lo pide explícitamente.

### Estándar de profundidad: patrones de un plan completo

Para productos de **complejidad media o alta**, el plan maestro suele incluir **muchas secciones**, tablas, listas de comprobación y criterios globales. **No** se exige el mismo número de líneas en todos los dominios (un script o una librería pequeña puede documentarse en menos extensión), sí un **patrón de completitud comparable en sustancia** al riesgo y alcance del producto.

**Patrones que un plan robusto suele incluir** (títulos al gusto del dominio; la sustancia importa más que el orden):

| Patrón | Utilidad para desarrollo y seguimiento |
|--------|----------------------------------------|
| Objetivos en varios niveles (negocio, actores, “triple resultado” o equivalente) | Criterios cuando haya que recortar o priorizar |
| Contexto de dominio o mercado con referencias verificables cuando aplique | Separar “por qué” de “qué construir” |
| **MVP** con entregables concretos **y** bloque **fuera del alcance inicial** explícito | Evitar deriva de alcance en implementación |
| Políticas y reglas de negocio detalladas (flujos, canales, límites) | Comportamiento esperado sin reinterpretar el chat |
| Tablas operativas (verificación, evidencias, responsabilidades) | Trazabilidad y definición de “hecho” |
| Modelo de datos o flujos conceptuales; analítica o definición de éxito | Contrato mental antes del código |
| Stack, arquitectura, seguridad, despliegue o entorno de ejecución | Menos decisiones ad hoc en la primera iteración |
| Infraestructura o escenarios (p. ej. dominio/hosting, GPU, colas) con alternativas y criterio | Decisiones documentadas, no solo nombres de herramienta |
| Estructura de carpetas **orientativa** del repositorio del producto | Alineación de módulos y rutas |
| **Criterios de aceptación globales** verificables (Definition of Done del release) | Cierre objetivo de fases |
| **Varios bloques de checklist** (planificación de producto, fase técnica, fases posteriores) | Seguimiento de avance por etapa sin mezclarlo todo |
| Documentos satélite en la misma carpeta (`Manual_…`, guías, plantillas) **enlazados** desde el plan | Profundidad sin inflar un solo archivo hasta lo ilegible |

**Contraste explícito:** un plan reducido a pocas secciones (por ejemplo solo objetivo, fases nominales y “decisiones pendientes” sin cerrar) **no** cumple el estándar de handoff de esta incubadora para trabajo serio de desarrollo y seguimiento, aunque sirva como borrador inicial. Los proyectos nuevos deben **converger** hacia una **densidad de especificación adecuada al riesgo del producto** **antes** de considerar la extracción; si el alcance es deliberadamente pequeño, el plan debe igualmente **justificar** la menor extensión con criterios de aceptación completos y orden de trabajo claros.

## Alcance

- Este documento describe el **proceso de la incubadora** y la convención de rutas.
- Cada aplicación o juego tiene su **plan maestro** dentro de su carpeta (`proyectos/<NombreCarpeta>/`), no en la raíz del contenedor.
- Puede haber **otras carpetas** bajo `proyectos/` con planes ya redactados; sirven solo como **lectura opcional** al navegar el repositorio. **Al crear o ampliar un proyecto nuevo**, el contenido y el nivel de detalle se derivan de **este plan maestro de la incubadora** y del brief del usuario, **sin** tratar ninguna otra carpeta como plantilla obligatoria por nombre o ruta.

## Idioma de los planes y del chat

El agente con la regla de incubación debe **alinearse al idioma en el que interactúa el usuario**: preguntas, análisis y `*_Plan.md` en **esa misma lengua** (por ejemplo inglés si el hilo va en inglés, español si va en español, italiano si va en italiano). Solo se usa otro idioma en los entregables si el usuario lo **pide de forma explícita**. La norma detallada está en `.cursor/rules/incubadora-arquitecto.mdc`.

## Mejora continua de la regla y de este plan

Con el tiempo, cada incubación o sesión de planificación puede sugerir **patrones mejores** (estructura de secciones, tipos de checklist, sub-tareas, cómo expresar “incompleto” sin marcar algo como hecho). El agente con la regla de incubación puede **proponer** cambios a:

- `.cursor/rules/incubadora-arquitecto.mdc`
- este archivo, `Incubadora_de_Proyectos_Plan.md`

**Solo** después de que **confirmes** que quieres incorporar esas ideas al repositorio. Así la plantilla evoluciona con tu criterio y no se sobrescribe sola tras cada chat.

Si una convención aplica **solo a un proyecto**, basta documentarla en el `*_Plan.md` de esa carpeta.

## Convenciones sugeridas para tareas en `*_Plan.md`

Objetivo: secciones detalladas y **no** dar por cerrado lo que sigue a medias. Complementa la sección **Nivel de detalle del `*_Plan.md` (handoff)** de este mismo documento: las tareas anidadas son el mecanismo; el nivel de detalle y las secciones obligatorias definen el **estándar de completitud** antes de extraer el proyecto.

- Usa listas con casilla: `- [ ]` pendiente, `- [x]` hecho. Para trabajo parcial puedes usar `- [ ]` con la etiqueta `(en curso)` o `(bloqueado)` en el mismo ítem, o una sub-lista hasta cerrar el bloque.
- **Sub-tareas:** anida con sangría bajo el ítem padre; **no marques el padre como hecho** hasta que las sub-tareas necesarias estén hechas o explícitamente fuera de alcance.
- **Jerarquía:** fases o épicas como encabezados (`##`), dentro de cada una checklist de ítems y, si hace falta, sub-ítems.

Ejemplo mínimo:

```markdown
## Fase: autenticación
- [ ] Diseño de flujo aprobado
  - [ ] Casos error y recuperación definidos
  - [ ] (en curso) Diagrama revisado por el equipo
- [ ] Implementación (no marcar hasta cerrar sub-tareas de diseño)
```

Puedes afinar esta sección en el repo cuando confirmes mejoras tras una sesión.

## Integración de reglas por proyecto

Por defecto en incubación no se crea `.cursorrules` por proyecto.  
Si se requiere una regla local para desarrollo, se define fuera de incubadora o por instrucción explícita del usuario.

## Hub reutilizable de reglas del equipo

La incubadora mantiene un hub local en `CURSORRULES/hub/` con estructura base:

- `rules/global/`, `rules/stack/`, `rules/domain/`
- `templates/plan/`, `templates/docs/`, `templates/cursorrules/`
- `packs/` y `scripts/`

Objetivo:

- reutilizar convenciones entre proyectos;
- evitar repetir redacción desde cero;
- evolucionar patrones del equipo con versionado y changelog.

## Convención de carpetas

| Ruta | Uso |
|------|-----|
| `proyectos/` | Semillas nuevas y, si lo deseas, **copias de proyectos en marcha** traídos solo para planear mejoras antes de volver a extraerlos a otro sitio para desarrollar. |
| `proyectos/<NombreCarpeta>/` | Una carpeta por idea; nombre en slug legible (ej. `pacman_html`, `puntos_tienda`). |
| `proyectos/<NombreCarpeta>/<NombreProyecto>_Plan.md` | Plan maestro de ese proyecto. `<NombreProyecto>` se deriva del nombre de la carpeta en forma legible con guiones bajos (ej. `pacman_html` → `Pacman_Html_Plan.md`). |
| `proyectos/<NombreCarpeta>/` | Contiene por defecto solo el `*_Plan.md` durante incubación. |

## Plan maestro: nombre único y sin archivos “puente”

- El único nombre deseado para el plan maestro de un proyecto bajo `proyectos/<NombreCarpeta>/` es **`<NombreProyecto>_Plan.md`**, con la misma regla de nombre que en la tabla anterior.
- Si al **migrar** o **analizar** un proyecto el documento de plan se llama `plan.md`, `Plan.md`, u otro nombre pero es **evidente** que es el plan maestro, debe **renombrarse** a `<NombreProyecto>_Plan.md`, **actualizarse todas las referencias** (README, enlaces, otros `.md`) y **eliminarse** el archivo con el nombre antiguo.
- **No** conviene conservar un segundo archivo que solo indique “el plan ahora es otro”: no aporta utilidad; cualquier contexto necesario debe ir **dentro** del `*_Plan.md` canónico.

## Proyectos que ya no están en `proyectos/`

Si **no existe** `proyectos/<NombreCarpeta>/`, no se asume un error ni que “hay que volver a crear el proyecto desde cero”. Lo habitual es una de estas causas:

- El proyecto **ya se extrajo** (copia o nuevo repo) y se está desarrollando fuera de la incubadora.
- El proyecto se **descartó** y la carpeta se eliminó a propósito.

Antes de crear de nuevo una carpeta con el mismo nombre, conviene **confirmar** si se trata de una **nueva** incubación o si el trabajo vive ya en otro sitio.

## Proyecto ya desarrollado migrado a `proyectos/`

Si tienes código en otro disco o repo y quieres **planear mejoras o cambios** con el agente **sin** usar el modo plan del editor en cada ocasión:

1. Copia o mueve el proyecto a `proyectos/<NombreCarpeta>/` (elige un slug claro; evita pisar otro proyecto sin querer).
2. Abre una **nueva pestaña** del Agente, **arrastra** la regla `.cursor/rules/incubadora-arquitecto.mdc` al mensaje y pide, por ejemplo, que **analice el proyecto** y **proponga mejoras**, o que **actualice el plan** según un objetivo que describas.
3. El asistente debe **analizar** y **dialogar contigo**: para cada mejora o característica nueva relevante, conviene **decidir juntos** qué entra, qué queda fuera o qué se pospone.
4. Lo acordado se **documenta** en el `*_Plan.md` de esa carpeta (y en el `README` solo si aporta contexto de planificación). **No** sustituye a implementar en código dentro de la incubadora: cuando toque codificar, **extrae** de nuevo la carpeta del proyecto a tu entorno de desarrollo habitual y trabaja allí según el plan.

Así el modo plan del editor queda **opcional** para esta fase; el hilo largo lo llevas en el chat del Agente con la regla cargada.

## Flujo de trabajo (una pestaña por proyecto)

1. Abrir una **nueva conversación** de agente dedicada a ese encargo.
2. Añadir al contexto la regla del proyecto arrastrándola desde el explorador de archivos (ver la guía siguiente).
3. Enviar el brief en el mensaje o referenciar un archivo (por ejemplo `brief.md`).
4. El asistente crea o actualiza `proyectos/<NombreCarpeta>/` con plan, README y scaffold según esa regla (planificación y archivos de apoyo, no ejecución del plan aquí).
5. Cuando toque desarrollar: **extraer** o **abrir como carpeta raíz** el proyecto en otro workspace (u otra copia del árbol en otro equipo) e implementar allí según el `*_Plan.md` llevado con el proyecto.

### Guía rápida: cómo invocar al agente con la regla (sin saber qué es un `.mdc`)

Los archivos `.mdc` en `.cursor/rules/` son **instrucciones del proyecto** para el asistente. No hace falta editarlos para el uso diario; hay que **incluir ese archivo en el mensaje** para que el agente actúe como **ingeniero planificador** o **arquitecto** (mismo rol). El método más claro es **arrastrarlo desde el explorador de archivos del editor** hasta el cuadro del chat del Agente.

**Preparación**

- Abre **esta carpeta** (`Incubadora_de_Proyectos`) como **carpeta raíz del workspace** en el editor (menú para abrir carpeta o arrastrar la carpeta al editor).

**En cada proyecto nuevo (una pestaña = un encargo)**

1. Abre una **nueva conversación** del **Agente** (o el chat con modo agente que use tu versión del editor). Usa **una pestaña distinta** por cada idea, para no mezclar contextos.
2. En el **explorador de archivos** del editor (árbol del proyecto), despliega la carpeta `.cursor`, luego `rules`, y localiza el archivo **`incubadora-arquitecto.mdc`**.
3. **Arrastra** ese archivo desde el explorador y **suéltalo** en el cuadro de texto del mensaje del Agente (suelta encima del área donde escribes). Así el archivo queda adjunto al mensaje. No confundas este archivo con documentos que puedan aparecer en otras rutas del sistema (por ejemplo planes guardados fuera de este repositorio).
4. Opcional: si tu versión del editor muestra **reglas del proyecto** o **Rules** en el menú de contexto del chat, puedes elegir la regla cuya descripción indique **incubadora (ingeniero planificador o arquitecto)**, en lugar de arrastrar el archivo.
5. **Escribe tu encargo** en el mismo mensaje. Puede ser una idea nueva (tipo de app, requisitos) o, si ya migraste un proyecto a `proyectos/<NombreCarpeta>/`, pedir **análisis y propuesta de mejoras** con decisiones por característica.
6. Envía el mensaje. El asistente debería tocar solo **documentos de planificación** bajo `proyectos/` según la regla, no implementar el producto en la incubadora.

**Si no ves el archivo en el explorador**

- Comprueba que el workspace abierto es la **raíz** de este repositorio (debe existir la carpeta `.cursor` junto a `proyectos` e `Incubadora_de_Proyectos_Plan.md`).
- Abre la ruta manualmente desde el menú del editor: **Archivo → Abrir archivo** y navega hasta `.cursor/rules/incubadora-arquitecto.mdc` dentro de `Incubadora_de_Proyectos`; luego arrastra la pestaña del archivo o el nombre del archivo al cuadro del mensaje, según permita tu interfaz.

**Ubicación de la regla (ruta relativa al repo)**

- `.cursor/rules/incubadora-arquitecto.mdc`

## Secretos y entornos

- No versionar claves API ni contraseñas en el brief ni en el código.
- Preferir `.env.example` con variables documentadas y `.env` en la lista de ignorados del repositorio.

## Próximos pasos habituales

- **Idea nueva:** afinar el `*_Plan.md` bajo `proyectos/<NombreCarpeta>/` mientras dure solo la fase de diseño.
- **Proyecto migrado:** iterar en el chat (análisis, mejoras, decisiones) y reflejarlas en el `*_Plan.md`; implementar código al **extraer** el proyecto fuera de la incubadora.
- **Tras una sesión útil:** si acordaste convenciones nuevas, pide al agente que las proponga para `.cursor/rules/incubadora-arquitecto.mdc` y este `Incubadora_de_Proyectos_Plan.md` y confirma antes de que las escriba.
- Tras extraer: implementación y cambios de código en el **workspace independiente** del producto; la incubadora no sustituye ese entorno.
