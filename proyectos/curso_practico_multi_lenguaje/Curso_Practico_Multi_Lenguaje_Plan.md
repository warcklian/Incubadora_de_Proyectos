# Curso practico multi-lenguaje — Plan maestro

**Fecha:** 2026-04-25  
**Estado:** listo para handoff de diseno e implementacion del producto curso **fuera** de esta incubadora (contenido y plataforma a construir en otro workspace).

## 1) Contexto y objetivo

Disenar un **curso practico adaptable** donde el estudiante (o el sistema) **elige** al inicio:

- **Que quiere aprender** (lenguaje, marco o tecnologia focal).
- **Que quiere construir** (juego, web, API, datos, automatizacion, visualizacion especializada, etc.).

El curso **no** es una traduccion lineal de un unico arco fijo (por ejemplo `CLI → juego 2D → API` en un solo lenguaje). Es un **mapa de competencias** comun con **rutas y fases** que se **seleccionan y parametrizan** segun el rol real de la tecnologia elegida y el tipo de producto.

### Objetivos principales

- Aprender **haciendo**, con proyecto en crecimiento y criterios de aceptacion medibles por modulo.
- **Aclarar desde el dia uno** el **alcance** de lo elegido: que puede hacer solo con esa tecnologia y **con que debe combinarse** (host, motor, lenguaje de logica, capa de datos).
- Mantener **calidad pedagogica** mediante **perfiles revisados** para lenguajes/tecnologias prioritarias y un modo **perfil generico** (menor detalle, mas responsabilidad del instructor o de plantillas auto-generadas supervisadas) para el resto.

### No-objetivos

- No pretender que **una sola sintaxis** cubra todas las capas de todo producto imaginable sin stack complementario.
- No sustituir la **documentacion oficial** de cada toolchain; el plan define **que** cubrir y **como** estructurar el curso, no reemplazar manuales.
- No fijar en incubadora el **codigo** del LMS, motores de evaluacion ni repositorios de lecciones: eso se implementa **fuera**, tomando este documento como especificacion.

### Relacion con el curso Python existente

El plan `proyectos/curso_python_practico/Curso_Python_Practico_Plan.md` puede usarse como **perfil de referencia completo** para la variante **Python** (sesion 0, fases, catalogo de proyectos, politica de dependencias). Este plan maestro define la **capa meta** y las **reglas de ensamblaje** entre perfiles; no duplica sesion a sesion el contenido Python.

---

## 2) Perfil del estudiante y supuestos

- Principiante o intermedio con objetivos declarados.
- Acceso a equipo con permisos razonables para instalar herramientas (salvo perfiles pensados para entornos restringidos; documentar alternativas).
- Editor y terminal (o entorno web segun se implemente el producto curso fuera de incubadora).

---

## 3) Principios de diseno del curso dinamico

### 3.1 Dos ejes de seleccion (obligatorios en la encuesta inicial)

1. **Tecnologia focal** (ej.: Python, JavaScript, SQL, HTML/CSS, shader language, ensamblador en un contexto dado).
2. **Tipo de producto objetivo** (ej.: juego web, API, CLI, app con base de datos, demo grafica con shaders).

La combinacion determina **arco curricular**, **herramientas** y **criterios de cierre**.

### 3.2 Regla de rol y stack complementario

Antes de empezar modulos tecnicos, el material o instructor debe dejar escrito (plantilla fija):

- **Rol de la tecnologia elegida** en el proyecto (logica principal, presentacion, datos, rendimiento critico, GPU).
- **Stack complementario permitido** cuando la focal no baste (tabla en seccion 6).
- **Proyecto integrador** acordado: una sola frase de entregable y lista de capas (UI, logica, datos, despliegue).

### 3.3 Competencias transversales (tronco meta)

Independientemente del lenguaje, el curso puede anclar modulos a **competencias** (con profundidad variable segun perfil):

- Entrada/salida y estado.
- Estructuras de datos y flujo de control.
- Funciones/modulos y organizacion del codigo o artefactos.
- Persistencia (archivos, base de datos, API).
- Errores, depuracion y pruebas (al nivel que el perfil permita).
- Integracion (HTTP, librerias, motor/host).

Cada **perfil** traduce cada competencia a **ejercicios concretos** y **artefactos** (extensiones, comandos, frameworks).

### 3.4 Calidad uniforme

- **Perfiles revisados (v1 recomendada):** al menos Python, JavaScript o TypeScript, SQL (en contexto app), HTML/CSS+JS para front/juego web minimo. Cada uno con Sesion 0, riesgos, proyectos minimos y enlaces de verificacion.
- **Perfil generico:** checklist corta + guia al instructor para elegir herramientas oficiales; **menor** granularidad que un perfil revisado; riesgo de inconsistencia si no se audita.

---

## 4) Arcos curriculares (plantillas de fases)

El sistema o el instructor **elige un arco** segun tipo de producto y rol de la tecnologia focal. No todos los arcos aplican a todas las focales.

| ID de arco | Descripcion resumida | Indicado cuando |
|------------|----------------------|-----------------|
| **A — Fundamentos app/logica** | CLI o scripts, datos locales, control de flujo fuerte | Lenguaje de proposito general |
| **B — Producto con interfaz** | UI web o escritorio segun perfil | HTML/CSS, JS/TS, o general con toolkit |
| **C — Servicios y datos** | API, persistencia, consultas, modelo de datos | Backend + **SQL** como capa datos |
| **D — Graficos en tiempo real** | Bucle de render, assets, input | Juegos 2D/3D con motor o biblioteca |
| **E — GPU / pipeline** | Shaders, passes, parametros, depuracion GPU | Tecnologia focal shader |
| **F — Bajo nivel / CPU** | Modelo de memoria, calling conventions, ensamblado-enlace (segun plataforma) | Tecnologia focal ensamblador (acotada a un objetivo seguro) |

**Regla:** si la focal es **solo** HTML/CSS, el arco de logica interactiva **incluye JavaScript** (u otra logica explicitada); el estudiante debe verlo en la encuesta, no como sorpresa a mitad de curso.

---

## 5) Mensajes pedagogicos obligatorios (plantillas cortas)

Usar texto fijo o con huecos `{tecnologia}`, `{proyecto}`:

### SQL

> SQL es un lenguaje de **consulta y gestion de datos** en sistemas de bases de datos. No sustituye la aplicacion que muestra pantallas o reglas de negocio: tu proyecto sera una **aplicacion (o API) que usa SQL** para guardar, consultar y mantener integridad de datos. Aprenderas modelo relacional, consultas, transacciones e indices en el contexto de `{proyecto}`.

### HTML / CSS

> HTML estructura el contenido y CSS define presentacion y layout. Para un **juego o app interactiva** completa, la **logica y el tiempo de ejecucion** las aporta normalmente **JavaScript** (u otro runtime acordado). Tu tronco visual sera HTML/CSS y el comportamiento se implementara en `{runtime}`.

### Shaders

> Los shaders describen **como** se calcula la imagen en la GPU. El curso se apoya en un **host** (motor, framework o demo minima) que carga geometria, texturas y uniforms; tu foco es el pipeline y el codigo shader, no fingir que el shader sustituye todo el producto sin ese host.

### Ensamblador

> El ensamblador es **bajo nivel** y depende de **arquitectura y ABI**. El curso se limita a objetivos acotados (por ejemplo rutina critica, llamada a funcion, lectura de memoria en demo controlada) con **entorno documentado** y sin prometer “app completa de escritorio” solo en ASM salvo que el perfil lo declare explicitamente como excepcion avanzada.

---

## 6) Matriz focal → rol → complementos tipicos

Esta tabla guia la **Sesion 0** y evita falsas expectativas. Ajustar en el producto final segun decisiones de stack.

| Focal | Rol principal en el proyecto | Complementos habituales | Arcos tipicos |
|-------|------------------------------|-------------------------|---------------|
| Python / JS / TS / Java / C# / Go / Rust / … | Logica de aplicacion | Toolkit UI o motor segun producto | A, B, C, D segun eleccion |
| HTML / CSS | Estructura y estilo | **JS/TS** para interactividad; opcional backend si hay datos remotos | B (+ A ligero en JS) |
| SQL | Datos | Host en lenguaje general o **API** + cliente minimo | C (y A en el host) |
| Shaders (GLSL, HLSL, WGSL, etc.) | Render GPU | Motor o sample app, herramientas de debug GPU | E (+ D fragmentado) |
| Ensamblador | Bajo nivel / optimizacion puntual | Ensamblador, enlazador, depurador, libc/runtime segun OS | F (acotado) |

---

## 7) Encuesta inicial (contrato con el estudiante)

Campos minimos a registrar antes del Modulo 1:

- [ ] Tecnologia focal elegida.
- [ ] Tipo de producto (juego web, API+DB, CLI, demo shader, etc.).
- [ ] Arco(s) asignados automaticamente o validados por instructor.
- [ ] Stack complementario aceptado (explicito).
- [ ] Entregable del proyecto integrador (una frase + criterios medibles).
- [ ] SO, editor, restricciones de red/permisos.
- [ ] Tiempo semanal estimado.

**Criterio de cierre de onboarding:** el estudiante confirma por escrito que entiende el rol de su tecnologia focal y los complementos; ejecuta un **artefacto minimo** definido por el perfil (hola mundo, query SELECT, triangulo en shader, etc.).

---

## 8) Perfiles de idioma/tecnologia (entregable del producto curso)

Cada **perfil** (fuera de incubadora, como datos o documentos versionados) debe incluir:

- Identificador estable (`python_3_12`, `web_html_css_js`, `sql_postgres`, …).
- **Sesion 0:** instalacion, comandos de verificacion, extensiones, errores frecuentes.
- Mapeo **competencia meta → modulo concreto** con ejemplos minimos y enlaces.
- **Catalogo de proyectos** filtrado por viabilidad en ese perfil.
- **Politica de paquetes/entornos** (equivalente a “sin venv” solo si el equipo lo valida por perfil; no imponer la politica Python a todos).
- **Definition of Done** por fase para ese perfil.

### Prioridad sugerida para elaborar perfiles (v1)

1. Python (reutilizar y recortar del plan existente).
2. JavaScript o TypeScript (web + Node segun producto).
3. SQL embebido en app (PostgreSQL o SQLite + host minimo documentado).
4. HTML/CSS + JS (juego canvas o DOM).
5. Perfil generico con checklist.

### Perfiles especializados (v2 o modulo avanzado)

- Shaders con host concreto (ej. WebGPU, Unity URP/HDRP, Godot — **elegir uno** por perfil, no mezclar sin aviso).
- Ensamblador con plantilla de laboratorio (Linux x86-64, Windows MASM, RISC-V emulado — **una linea base** por perfil).

---

## 9) Catalogo de proyectos (vision multi-lenguaje)

Mantener un **ID de proyecto** estable y columnas **perfiles admitidos** y **notas de integracion**.

Ejemplos de filas conceptuales (el producto curso debe expandir la tabla):

| ID | Idea | SQL | HTML/CSS | JS | Python | Shaders | ASM |
|----|------|-----|----------|----|--------|---------|-----|
| P-CLI-TIENDA | Simulador tienda CLI | opcional SQLite | no | no | si | no | no |
| P-WEB-JUEGO-MIN | Juego web 2D simple | opcional ranking | si | si | opcional backend | no | no |
| P-API-TAREAS | API + persistencia | si | opcional front | opcional | si | no | no |
| P-DEMO-SHADER | Demo pipeline GPU | no | segun host | segun host | segun host | si | no |
| P-ASM-LAB | Laboratorio bajo nivel | no | no | no | no | no | si (acotado) |

---

## 10) Metodo por sesion (herencia del curso Python)

Mantener el patron operativo ya validado en el otro plan:

1. Mini contexto (2-5 min).
2. Codigo o artefacto guiado (15-30 min).
3. Reto incremental (15-40 min).
4. Diagnostico por salida (consola, red, DB, frame debugger, etc.).
5. Retroalimentacion: pistas primero; correccion directa solo si hay bloqueo.

---

## 11) Arquitectura del **producto** curso (fuera de incubadora)

Componentes logicos sugeridos (nombres orientativos):

- **Motor de rutas:** entrada encuesta → arco(s) + lista de modulos instanciados.
- **Biblioteca de perfiles:** datos versionados por `profile_id`.
- **Plantillas de leccion:** slots para codigo, comandos, “si perfil X entonces bloque Y”.
- **Seguimiento:** registro de elecciones y criterios de cierre (LMS, repo, hoja, lo que se implemente).

No se prescribe stack de implementacion aqui; debe decidirse en el workspace de producto y documentarse alli.

---

## 12) Contratos y datos

- **Encuesta inicial:** esquema JSON o formulario equivalente con los campos de la seccion 7.
- **Seleccion de ruta:** registro immutable de `{ focal, producto, complementos, arcos }` por cohorte o por estudiante.
- **Entregables:** cada modulo define **salida observable** (comando, captura, test, query, render).

---

## 13) Criterios de aceptacion globales (Definition of Done del diseno del curso)

- [ ] Existe documentacion de **al menos cuatro** perfiles revisados (los de la lista v1) con Sesion 0 y proyecto minimo verificable.
- [ ] La encuesta inicial y las plantillas de la seccion 5 estan integradas en el flujo (texto o UI).
- [ ] La matriz de la seccion 6 esta implementada como **reglas** (tabla configurable o codigo) sin contradicciones obvias.
- [ ] Cada arco de la seccion 4 tiene **criterios de cierre** por fase.
- [ ] Hay estrategia para **perfil generico** (limitaciones explicitas al estudiante).

---

## 14) Seguridad y uso responsable

- Scraping, bots y APIs externas: politicas de uso, rate limits y datos personales segun jurisdiccion del producto.
- Ensamblador y bajo nivel: evitar ejemplos que confundan **codigo ejecutable malicioso** con pedagogia; laboratorios aislados.
- SQL: ensenar parametrizacion de consultas y permisos minimos en ejemplos con servidor real.

---

## 15) Verificacion y calidad pedagogica

- **Revision por pares** de cada perfil v1 (un instructor distinto al autor ejecuta Sesion 0 en maquina limpia).
- **Prueba de consistencia:** tres combinaciones encuesta → ruta generada → revisadas manualmente.
- **Metricas opcionales:** tiempo hasta primer artefacto ejecutable, tasa de abandono en Sesion 0 (si hay LMS).

---

## 16) Extraccion y continuidad

1. Copiar esta carpeta o solo `Curso_Practico_Multi_Lenguaje_Plan.md` al workspace del producto curso.
2. Crear alli repositorio de implementacion (LMS, generador estatico, CLI, etc.).
3. Mantener **version** del plan en el repo de producto; la incubadora puede quedar desactualizada si el desarrollo avanza solo fuera.

---

## 17) Riesgos

- **Expectativas irreales** si la UI no explica complementos antes de pagar o matricularse.
- **Coste de mantenimiento** de N perfiles x M versiones de herramientas.
- **Dispersion** si se intentan demasiados lenguajes sin revision.

---

## 18) Orden de trabajo recomendado (implementacion fuera de incubadora)

- [ ] Fijar formato de perfiles (YAML, JSON, Markdown estructurado).
- [ ] Implementar encuesta inicial y persistencia de contrato.
- [ ] Implementar motor de rutas + matriz focal/complemento.
- [ ] Portar perfil Python desde el plan existente como primera validacion end-to-end.
- [ ] Anadir perfiles JS/TS web y SQL+host.
- [ ] Anadir perfil HTML/CSS+JS y prueba de juego minimo.
- [ ] Documentar perfiles v2 (shader, ASM) o marcarlos como extension.
- [ ] Pasar revision de consistencia (seccion 15).

---

## 19) Pendientes explicitos para siguientes iteraciones (conversacion con el usuario)

Los siguientes puntos quedan abiertos a ampliacion cuando indiques prioridades:

- [ ] Lista cerrada de **perfiles v1** (orden y herramientas exactas: motor para shaders, motor juego 2D por defecto, etc.).
- [ ] Politica unificada de **entornos virtuales** vs instalacion global **por perfil** (no copiar ciegamente la politica del curso Python).
- [ ] Integracion con **evaluacion automatica** o solo instructor.
- [ ] Idiomas naturales del estudiante (solo espanol al inicio o i18n).
- [ ] Licencias de contenidos y assets reutilizables entre perfiles.

---

## 20) Checklist de completitud del **plan** (meta)

- [x] Objetivos y no-objetivos definidos.
- [x] Encuesta inicial y contrato con el estudiante.
- [x] Arcos curriculares multiples y reglas de seleccion.
- [x] Matriz focal / complementos / SQL como capa datos / HTML+JS.
- [x] Estrategia de calidad (perfiles revisados vs generico).
- [x] Orden de implementacion y extraccion.
- [ ] Detalle de **cada** perfil v1 (se elabora en el repo de producto o en ampliaciones futuras de este plan, segun acuerdes).

**Ultima revision del documento:** 2026-04-25 — creacion inicial con acuerdos de las sesiones de chat sobre curso multi-lenguaje y tecnologias distintas (SQL, web, shaders, ASM).
