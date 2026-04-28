# Curso Python Practico Plan Maestro

**Fecha:** 2026-04-24  
**Estado:** listo para handoff de implementacion fuera de incubadora

## 1) Contexto y objetivo

Disenar un curso completo de Python, desde basico hasta avanzado, con enfoque 100% practico y orientado a proyecto.

- Objetivo principal: aprender programacion escribiendo y ejecutando codigo desde la primera clase.
- Objetivo pedagogico: cada concepto (variable, lista, tupla, diccionario, funcion, clase, etc.) se introduce con uso real dentro de un proyecto en crecimiento.
- Objetivo de resultado: que el estudiante termine con un portafolio progresivo y al menos un proyecto avanzado funcional.

### No-objetivos

- No priorizar historia del lenguaje ni teoria extensa.
- No convertir el curso en solo lectura de diapositivas.
- No corregir automaticamente todo el codigo del alumno sin que intente primero.

## 2) Perfil del estudiante y supuestos

- Perfil: estudiante sin experiencia previa o con base minima.
- Entorno base recomendado: Python 3.12+, terminal local y editor de codigo.
- Modalidad: practica guiada + retos + depuracion guiada.

### 2.1 Ambientacion del equipo (Sesion 0, obligatoria)

Objetivo: no asumir que Python ni el editor estan listos. Se parte de cero y se bifurca segun respuestas.

#### Preguntas iniciales (si/no)

1. ¿Tienes instalado Python 3.12 o superior?
2. ¿Puedes abrir una terminal y ejecutar un comando simple?
3. ¿Que editor usas (Cursor, VS Code, PyCharm, otro)?
4. ¿Puedes ejecutar un archivo `.py` desde el editor o solo desde terminal?
5. ¿Tienes permisos de administrador en tu equipo (para instaladores)?

#### Bifurcacion

- Si todas las respuestas son afirmativas y `python --version` (o `py -3`) muestra 3.12+: ir directo al curso (Sesion 1).
- Si falta algo: seguir la guia de instalacion correspondiente y repetir verificacion hasta pasar el checklist.

#### Checklist minimo de verificacion (debe cumplirse todo)

- [ ] `python --version` o `py -3 --version` muestra 3.12+ (o la version acordada en el curso).
- [ ] `python -c "print('ok')"` imprime `ok` en terminal.
- [ ] El editor abre un archivo `.py` y puede ejecutarlo o, como minimo, el estudiante sabe ejecutarlo desde terminal en la carpeta del proyecto.

#### Instalacion de Python (Windows, directo)

1. Descargar instalador oficial desde `https://www.python.org/downloads/windows/`.
2. En el instalador, marcar **Add python.exe to PATH** (o equivalente en tu version).
3. Instalar para **todos los usuarios** si es posible (evita problemas de permisos).
4. Cerrar y reabrir la terminal.
5. Verificar version con `python --version` o `py -3 --version`.

Notas Windows:

- Si `python` no funciona pero `py` si, usar `py -3` como comando principal durante el curso.
- Si hay multiples versiones, fijar una version objetivo y documentarla en el seguimiento del estudiante.

#### Instalacion de Python (macOS / Linux, directo)

- macOS: instalar con el metodo oficial recomendado por python.org o el gestor que use el estudiante (Homebrew, etc.), siempre verificando version con `python3 --version`.
- Linux: usar el gestor de paquetes de la distro o `python.org`, verificando `python3 --version`.

#### Editor: extensiones y ejecucion (orientacion practica)

- Cursor / VS Code:
  - Instalar extension **Python** (Microsoft).
  - Opcional recomendado: **Pylance** (tipado y ayudas).
  - Configurar interprete Python a la version instalada (selector de interprete).
  - Probar ejecutar un archivo con comando equivalente a **Run Python File** o ejecutar desde terminal integrada.
- PyCharm:
  - Crear proyecto o abrir carpeta.
  - Seleccionar interprete Python correcto.
  - Ejecutar con boton Run y verificar consola.

#### Si el estudiante no puede ejecutar desde el editor

- Camino permitido: ejecutar siempre desde terminal con `python archivo.py` o `py -3 archivo.py`.
- Objetivo: que no se bloquee el aprendizaje por el editor; el editor se mejora en paralelo.

#### Dependencias de terceros (politica del curso: sin `venv`)

Este curso **no** usa entornos virtuales (`venv`, `virtualenv`, conda env como aislamiento obligatorio). Objetivo: menos friccion en equipos restringidos o alumnos nuevos; se compensa con **un solo interprete acordado** y reglas claras.

- Instalar paquetes con el **mismo** comando de Python que usara el curso:
  - Windows: `py -3 -m pip install --user <paquete>` (o `python -m pip install --user <paquete>` si ese es el comando fijado en Sesion 0).
  - macOS / Linux: `python3 -m pip install --user <paquete>` (ajustar al binario acordado).
- `--user` instala en el perfil del usuario (suele evitar permisos de administrador y reduce choques con paquetes del sistema en algunas distros).
- Mantener en el proyecto (fuera de incubadora, al implementar) un archivo **`requirements.txt`** con versiones acotadas cuando el proyecto lo necesite; reinstalar con `python -m pip install --user -r requirements.txt` en el nuevo equipo **sin** crear `venv`.
- Verificar instalacion: `python -m pip show <paquete>` o import en consola `python -c "import pygame; print(pygame.__version__)"` (ejemplo; sustituir paquete segun ruta).
- Si aparece conflicto de versiones entre dos cursos distintos en la misma maquina: acotar versiones en `requirements.txt` y reinstalar explicito; como plan B extremo, **segunda instalacion de Python** solo para este curso (otra carpeta / otro launcher `py -3.x`), aun asi **sin** `venv`.

#### Criterio de cierre de Sesion 0

- El estudiante ejecuta un `.py` minimo que imprime una linea y confirma la salida.
- Queda documentado en seguimiento (fuera de incubadora): SO, version de Python, editor, comando usado para ejecutar y **comando acordado para `pip install --user`** (misma familia que `python`/`py -3`).

## 3) Enfoque didactico (aprender haciendo)

### Metodo troncal por sesion

1. Mini contexto (2-5 min): para que sirve lo que se vera.
2. Codigo guiado (15-30 min): escribir y ejecutar juntos.
3. Reto incremental (15-40 min): el estudiante modifica o completa el codigo.
4. Diagnostico por salida de terminal: comparar salida esperada vs salida real.
5. Retroalimentacion: primero explicacion por chat; corregir codigo directo solo si el estudiante no puede avanzar tras 1-2 intentos.

### Autonomia del estudiante (eleccion del proyecto)

- El instructor o material del curso **sugiere** proyectos y variantes (juegos y no-juegos) con pros/contras y prerequisitos.
- **El estudiante decide** el camino principal de aprendizaje (proyecto troncal y proyecto final).
- El plan de sesiones se **adapta** al proyecto elegido, manteniendo los mismos objetivos de competencias por modulo.
- Cada eleccion debe quedar registrada en el seguimiento del curso (fuera de incubadora) con:
  - proyecto elegido;
  - motivacion breve;
  - alcance MVP del proyecto;
  - riesgos y plan B si el proyecto se vuelve demasiado grande.

### Politica de correccion

- Primero: preguntas de guia y pistas.
- Segundo: explicar error exacto y como pensar la solucion.
- Tercero (si se bloquea): correccion puntual del archivo, muy documentada.

## 4) Arquitectura del curso por fases

## Fase A - Fundamentos con proyecto unico (CLI)

Proyecto base sugerido (no obligatorio): **Simulador de Tienda y Misiones** (texto en terminal).

Se aprende:
- variables, tipos, operadores;
- if/elif/else;
- listas, tuplas, diccionarios, sets;
- bucles y funciones;
- manejo de errores basico.

Producto al cierre:
- programa CLI con menu;
- inventario simple;
- puntos, monedas y mini misiones;
- guardado/carga local (JSON).

## Fase B - Intermedio con modularizacion y datos

Evolucion del proyecto base y/o segundo proyecto:
- modularizacion por archivos;
- pruebas unitarias basicas;
- lectura/escritura de archivos;
- consumo de APIs;
- logging.

Producto al cierre:
- estructura por modulos;
- validaciones y mensajes de error claros;
- pruebas clave automatizadas.

## Fase C - Avanzado por rutas de especializacion

Rutas:
1. Juegos 2D (Pygame o Arcade).
2. Automatizacion/CLI profesional.
3. Datos y automatizacion de reportes.
4. Web backend (FastAPI) con CLI cliente.

Producto al cierre:
- proyecto avanzado completo;
- documentacion tecnica minima;
- evidencias de ejecucion y pruebas;
- (opcional recomendado en Windows) **ejecutable `.exe`** para distribuir el juego o la utilidad sin pedir al usuario que abra terminal; ver bloque siguiente.

### Entregable opcional: ejecutable `.exe` (Windows)

Objetivo: que el estudiante pueda **entregar un binario** que alguien mas ejecute con doble clic (o desde carpeta), sin instalar Python en la maquina destino. En el curso es **opcional**: si choca con tiempo, antivirus o complejidad, el cierre valido sigue siendo `python main.py` documentado en README.

**Cuando tiene sentido**

- Juegos 2D (Pygame / Arcade), utilidades con ventana o **CLI** que quieran regalar/compartir en Windows.
- **Ruta web FastAPI:** el despliegue habitual es proceso/servicio (`uvicorn`) o contenedor; empaquetar el servidor en un `.exe` monolitico es posible (p. ej. PyInstaller) pero **no** es el patron principal del curso. Para esa ruta, priorizar README de arranque y, si se desea .exe, tratarlo como extension avanzada.

**Herramienta sugerida:** [PyInstaller](https://pyinstaller.org/en/stable/) instalado con la misma politica que el resto del curso: `python -m pip install --user pyinstaller` (sin `venv`).

**Fases minimas (orden practico)**

1. **Punto de entrada unico:** un `main.py` (o equivalente) que arranque el juego o la CLI sin depender de “estar parado” en una carpeta magica del IDE.
2. **Prueba en consola:** el mismo comando que usara PyInstaller (`python main.py`) funciona desde la carpeta del proyecto en terminal limpia.
3. **Primer build:** `pyinstaller --onedir main.py` (suele fallar menos con assets y DLLs de Pygame que `--onefile` al inicio).
4. **Datos embebidos:** si hay `assets/` o JSON de config, usar `--add-data` (en Windows el separador es `;` en la linea de comandos de PyInstaller).
5. **Prueba del artefacto:** ejecutar el `.exe` generado **fuera** del IDE, en una copia de la carpeta `dist`, en otra ruta corta sin espacios raros; comprobar que carga imagenes/sonidos si aplica.
6. **Opcional `--onefile`:** solo si `--onedir` ya es estable; avisar primer arranque lento y posibles falsos positivos de antivirus.

**Riesgos a mencionar en clase**

- Antivirus o SmartScreen pueden bloquear binarios no firmados; no es culpa del alumno: documentar “desbloquear” o usar carpeta de confianza segun politica del equipo.
- Tamaño grande del ejecutable es normal (incluye runtime).
- Si el programa depende de variables de entorno o rutas absolutas del PC del desarrollador, el .exe fallara en otro PC hasta parametrizar o rutas relativas.

**Evidencia de cierre (si se elige esta opcion)**

- Carpeta `dist/...` o el `.exe` final + **comando exacto** usado para generarlo (pegar en README).
- Captura o nota de prueba en maquina distinta o en usuario de Windows sin Python en PATH.

## 5) Catalogo de proyectos (investigacion web)

Se priorizan proyectos de complejidad progresiva, motivadores y utiles.

### Referentes motivacionales (Python en el mundo real, con matices)

Objetivo: que el estudiante entienda **para que sirve Python de verdad** en sistemas grandes, sin mitos. En productos complejos, Python suele brillar en **automatizacion**, **servicios**, **datos/ML**, **herramientas** y **scripting**; muchas veces convive con **C/C++/Rust** en partes ultra criticas de rendimiento.

Mensaje para el aula (30-90 segundos, repetible al inicio de Fase B/C):

- No se trata de “todo esta hecho 100% en Python”, sino de “Python aparece donde importa la velocidad de iteracion, la claridad y la integracion”.
- Lo que el estudiante construye en el curso (CLI, juegos 2D, APIs) es **entrenamiento real** para esos mismos habitos: decomponer problemas, automatizar, medir, refactorizar.

Ejemplos concretos (para mostrar capacidades; el instructor puede abrir 1-2 enlaces y leer un parrafo en voz alta):

- **NASA / operaciones complejas (historia documentada):** caso de automatizacion de flujo de trabajo con Python en un contexto de alta exigencia (articulo en `python.org` sobre United Space Alliance / WAS).
  - https://www.python.org/about/success/usa/
- **Spotify (backend y analisis a escala):** post de ingenieria donde explican uso intensivo de Python en servicios y pipelines (incluye referencia a Luigi).
  - https://engineering.atspotify.com/2013/03/how-we-use-python-at-spotify/
- **Dropbox (cliente desktop a escala):** migracion masiva de codigo Python en el cliente usado por millones de personas (menciona >1M lineas de logica Python en el articulo).
  - https://dropbox.tech/application/incrementally-migrating-over-one-million-lines-of-code-from-python-2-to-python-3
- **Netflix (ciencia de datos / ML / automatizacion):** Metaflow nacio en Netflix para llevar proyectos de datos/ML desde prototipo a produccion (lib Python open source).
  - https://docs.metaflow.org/introduction/what-is-metaflow
  - (opcional) articulo del Tech Blog: https://netflixtechblog.com/python-at-netflix-bba45dae649e
- **Meta / Instagram (Python en produccion y mejora del runtime):** ejemplo reciente donde explican Python (Django) en frontend server y trabajo en el runtime de CPython por escala.
  - https://engineering.fb.com/2023/08/15/developer-tools/immortal-objects-for-python-instagram-meta/
- **Blender (3D):** Blender se extiende con Python; la documentacion oficial describe scripting como vía principal para automatizar areas del producto.
  - https://docs.blender.org/manual/en/latest/advanced/scripting/introduction.html
- **EVE Online (MMO):** comunicados oficiales del estudio sobre Stackless Python en su stack (util para motivar “concurrencia masiva”, aunque el detalle interno evoluciona con el tiempo).
  - https://www.eveonline.com/news/view/stackless-python-2.7
- **Juegos “hechos con Python” (ejemplo claro y verificable):** Frets on Fire es un caso clasico de juego conocido escrito en Python (documentacion de fuentes del proyecto).
  - https://fretsonfire.sourceforge.net/documentation/source/
- **Juegos AAA (caso historico de scripting del servidor):** Battlefield 2 es un ejemplo frecuentemente citado de integracion de Python en scripting/modding del lado servidor (documentacion de comunidad/modding; util como “caso de estudio”, no como stack actual universal).
  - https://classic-battlefield-modding.fandom.com/wiki/BF2_Python_Overview

Actividad corta recomendada (15-20 min, sin instalar nada extra):

1. El estudiante elige **2** referentes de la lista (uno “producto” y uno “juego/herramienta creativa”).
2. Busca **una** frase clave en la pagina (que mencione Python) y la copia al seguimiento con el enlace.
3. Responde en una linea: **que problema** resuelve Python en ese caso (no “porque Python mola”).

### Directrices visuales y de escala (juegos 2D y ventanas)

Objetivo: que el proyecto se vea **prolijo y atractivo**, sin sacrificar claridad ni ocupar mal el espacio en ventanas pequenas.

#### Perfil visual (lo decide el estudiante)

Antes de implementar graficos, el instructor debe preguntar y registrar una opcion:

- **Modo A - Pulido visual:** mas detalle (sprites/tileset, animaciones simples, efectos leves). Mayor tiempo en assets y pulido.
- **Modo B - Figuras simples:** prioridad pedagogica en mecanicas; graficos minimalistas pero **ordenados** (primitivas + paleta + tipografia/HUD claro).

Reglas que aplican **siempre** (A y B):

- Escala coherente con la ventana (nada “ancho por defecto” sin relacion con la grilla).
- Legibilidad: contraste, tamano de texto HUD, silueta clara del jugador.

Reglas especificas del **Modo A**:

- Aplica la seccion **Mas alla de primitivas geometricas** tal como esta escrita abajo (sprites/tilesets en entregables finales de UI).

Reglas especificas del **Modo B**:

- Se permiten primitivas como estetica final si cumplen una **mini-guia de estilo**: paleta fija (5-8 colores), grosores consistentes, iconos simples “hechos a mano” (cuadrados redondeados), HUD legible.
- Si el estudiante quiere “simple” por tiempo, igual debe cumplir proporcion/escala (no serpiente gigante).

**Resolucion y layout**

- Fijar un tamano de ventana objetivo temprano (ej. 960x540 o 1280x720) y disenar **todo** en funcion de eso.
- Evitar elementos “gigantes” que consuman el tablero: si algo se ve grande, casi siempre es **mala escala**, no “mala libreria”.
- Mantener **margenes** para HUD (puntos, vidas, nivel) para no tapar el area jugable.

**Snake y juegos basados en grilla**

- Tratar el snake como **celdas de grilla**: el grosor del cuerpo debe ser coherente con `celda = ventana / columnas_fila`.
- Regla practica: el segmento ocupa **una celda** (o una fraccion clara, ej. 0.85 de celda) para que quede aire entre segmentos y no parezca un bloque solido enorme.
- La “cabeza” puede diferenciarse por color/sprite/borde, no necesariamente por ser mas ancha.

**Plataformas y tiles**

- Preferir tiles **pequenos** (tipico 16x16 o 32x32) para poder mostrar mas mundo y dar forma a plataformas, fondos y props.
- Si se usan bloques, evitar “ladrillos gigantes” salvo que sea decision de diseno consciente.

**Mas alla de primitivas geometricas**

- Esta permitido empezar con rectangulos/circulos para aprender colisiones.
- Si el estudiante eligio **Modo A**, el entregable final con ventana debe incluir **sprites** (PNG) o tilesets simples.
- Si el estudiante eligio **Modo B**, el entregable final puede quedarse en primitivas **solo** si cumple la mini-guia de estilo del modo B (no se penaliza por falta de sprites; si se penaliza, es por desorden visual o mala escala).
- Lineamientos de calidad minima:
  - sprites consistentes (misma escala, mismo estilo);
  - fondo simple pero cuidado (gradiente, parallax leve, patron repetible);
  - feedback visual (particulas simples, flashes cortos, shake leve) sin exagerar.

**Assets y licencias**

- Usar packs **libres** con licencia clara y **atribucion** cuando aplique.
- Mantener una carpeta `assets/` con nombres claros y versionado simple.

**Rendimiento y legibilidad**

- Evitar texturas enormes reescaladas en runtime sin necesidad.
- Probar a 60 FPS objetivo; si baja, reducir efectos o tamano de sprites.

### Menu rapido para eleccion del estudiante (elige 1 troncal + opcional 1 mini)

**Juegos (CLI o 2D):**

| ID | Proyecto | Dificultad | Por que sirve | Innovacion facil |
|----|-----------|------------|---------------|-------------------|
| J1 | Adivina el numero / Word guessing | baja | entrada/salida, aleatorio, bucles | modo dificultad + pistas + ranking local |
| J2 | Piedra papel tijera (serie al mejor de N) | baja | condicionales, contadores | torneo, estadisticas, modo trampa detectable |
| J3 | Tic-tac-toe (texto) | media-baja | matrices/listas, validacion | IA simple, tablero grande, variantes de reglas |
| J4 | Snake avanzado | media | estado, colisiones, listas | ver bloque **J4+** abajo |
| J5 | Pong / Breakout / Arkanoid | media | fisica simple, colisiones | bloques con HP, power-ups, niveles |
| J6 | Flappy / endless runner | media | scroll, spawn, dificultad progresiva | skins, objetos buenos/malos, daily run |
| J7 | Space invaders / shooter por oleadas | media-alta | sprites, oleadas, upgrades | patrones de enemigos, jefes, economia de power-ups |
| J8 | Plataformas por niveles | alta | colisiones, camaras, contenido | checkpoints, coleccionables, speedrun timer |

**No-juegos (CLI / datos / automatizacion):**

| ID | Proyecto | Dificultad | Por que sirve | Innovacion facil |
|----|-----------|------------|---------------|-------------------|
| U1 | Gestor de tareas + persistencia JSON | media-baja | CRUD, archivos, validacion | etiquetas, busqueda, modo oscuro CLI |
| U2 | Organizador de archivos por reglas | media | `pathlib`, reglas, seguridad | dry-run, reglas YAML, logs |
| U3 | Weather CLI con API | media | HTTP, JSON, errores | cache local, unidades, favoritos |
| U4 | Monitor de cambios (precio/stock/web) | media-alta | scraping responsable o API | alertas, rate limit, historial |
| U5 | Bot de recordatorios (local) | media | tiempo, scheduling simple | integracion calendario export |
| U6 | Mini backend FastAPI + cliente CLI | alta | HTTP, modelos, auth basica | roles, rate limit, OpenAPI |

### J4+ - Snake como plataforma de mini-juegos (innovacion guiada)

Idea central: **Snake como juego base**, y cada X puntos o al entrar a un portal se abre un **nivel bonus** con otra mecanica corta (30-120 segundos), luego regresa al Snake con una recompensa.

Variantes bonus (ejemplos concretos):

1. **Snake -> Shooter (navecitas):** la cabeza se convierte en nave; disparas hacia arriba; enemigos en filas; al terminar vuelves al Snake con power-up.
2. **Snake -> Breakout con bloques con HP:** la pelota rebota; bloques tienen un numero N y requieren N golpes; la barra se controla con teclado; si pierdes, penalizacion suave (no game over total del run).
3. **Snake -> modo puzzle:** tablero con “comida” que solo aparece si resuelves una mini condicion (ej. suma objetivo con pickups).
4. **Snake -> boss rush mini:** un solo enemigo con patron simple de ataque (telegrafiado) y ventana de dano.

Reglas de diseño para que no explote el alcance:

- Cada bonus es un **modulo** con interfaz comun: `entrada()`, `tick(dt)`, `dibujar()`, `terminado() -> bool`, `recompensa()`.
- El bonus debe poder **desactivarse** con flag para debugging.
- Se define un MVP: 1 bonus; version completa: 2-3 bonus.

### Preguntas al estudiante (innovacion y mezcla)

Antes de cerrar el proyecto troncal, el instructor pregunta:

1. ¿Quieres innovacion **ligera** (reglas nuevas) o **fuerte** (fusion de generos con modos bonus)?
2. ¿Te gusta mas **accion**, **puzzle**, **estrategia**, **simulacion**, **datos**?
3. ¿Quieres que el proyecto tenga **historia** minima o solo mecanicas?
4. ¿Tienes referencias favoritas (juegos, peliculas, musica, deportes) para tematizar sprites/colores?
5. ¿Cuanto tiempo semanal real tienes (2h, 5h, 10h)?
6. ¿Que perfil visual quieres para el juego/proyecto con ventana?
   - **Modo A (pulido):** sprites/tileset y mas detalle visual.
   - **Modo B (simple):** figuras geometricas minimalistas pero ordenadas y bien escaladas.
7. Si eliges Modo A: ¿prefieres estilo **pixel art**, **vector simple**, o **realista-lite** (fotos recortadas)?

### Protocolo de investigacion web (actualidad + edad + intereses)

Objetivo: que el instructor no invente todo desde memoria; debe traer **3-8 ideas frescas** por sesion de ideacion.

Pasos:

1. Preguntar edad aproximada e intereses (3 palabras).
2. Buscar en internet con consultas como:
   - `python pygame project ideas`
   - `python beginner game projects`
   - `itch.io game jams` (temas actuales)
   - `game jam brainstorm constraints`
3. Filtrar ideas a **MVP realista** segun tiempo del estudiante.
4. Presentar opciones como tabla: nombre, mecanica, riesgo, tiempo estimado.
5. El estudiante elige; la eleccion queda registrada en seguimiento (fuera de incubadora).

### Fuentes de referencia usadas

- Dataquest (ideas y progresion de proyectos): https://www.dataquest.io/blog/python-projects-for-beginners/
- freeCodeCamp Espanol (lista practica de proyectos iniciales): https://www.freecodecamp.org/espanol/news/25-proyectos-en-python-para-principiantes/
- ACTE (guia de proyectos Pygame, referencia 2026 en resultados de busqueda): https://www.acte.in/pygame-projects-guide
- Arcade examples (niveles, sprites, mecanicas): https://api.arcade.academy/en/3.3.3/example_code/index.html
- Real Python (framework Arcade y buenas practicas): https://realpython.com/arcade-python-game-framework/
- Invent With Python (proyectos didacticos y codigo abierto): https://inventwithpython.com/es/
- itch.io jams (temas actuales y comunidad): https://itch.io/jams
- Game Developer (brainstorm con restricciones para jams): https://www.gamedeveloper.com/design/coming-up-with-ideas-for-a-game-jam-game
- Python.org success stories (NASA / WAS): https://www.python.org/about/success/usa/
- Spotify Engineering (How we use Python at Spotify): https://engineering.atspotify.com/2013/03/how-we-use-python-at-spotify/
- Dropbox Tech (migracion masiva a Python 3 en el cliente desktop): https://dropbox.tech/application/incrementally-migrating-over-one-million-lines-of-code-from-python-2-to-python-3
- Metaflow docs (origen Netflix; biblioteca Python): https://docs.metaflow.org/introduction/what-is-metaflow
- Netflix Tech Blog (Python at Netflix): https://netflixtechblog.com/python-at-netflix-bba45dae649e
- Engineering at Meta (Instagram + mejoras a CPython): https://engineering.fb.com/2023/08/15/developer-tools/immortal-objects-for-python-instagram-meta/
- Blender Manual (scripting con Python): https://docs.blender.org/manual/en/latest/advanced/scripting/introduction.html
- EVE Online (notas oficiales sobre Stackless Python): https://www.eveonline.com/news/view/stackless-python-2.7
- Frets on Fire (guia de fuentes / proyecto en Python): https://fretsonfire.sourceforge.net/documentation/source/
- Battlefield 2 Python overview (wiki de modding; caso historico): https://classic-battlefield-modding.fandom.com/wiki/BF2_Python_Overview
- PyInstaller (documentacion oficial; empaquetado a `.exe` en Windows): https://pyinstaller.org/en/stable/

## 6) Ruta curricular detallada (modulos)

## Modulo 01 - Variables y salida en terminal
- Meta: declarar, reasignar y usar variables en calculos reales del proyecto.
- Resultado: prototipo CLI imprime estado del jugador.
- Reto: corregir calculo de puntos y energia.

## Modulo 02 - Estructuras de datos
- Meta: usar listas, tuplas y diccionarios para inventario, mapa y config.
- Resultado: inventario jugable con altas/bajas.
- Reto: detectar duplicados y validar cantidades.

## Modulo 03 - Condicionales y bucles
- Meta: crear flujo de juego con reglas y menu iterativo.
- Resultado: ciclo de juego estable.
- Reto: resolver bug de opcion invalida sin romper el bucle.

## Modulo 04 - Funciones y modularizacion inicial
- Meta: separar logica repetida.
- Resultado: funciones para acciones del jugador.
- Reto: refactor de bloque largo a funciones pequenas.

## Modulo 05 - Archivos y persistencia
- Meta: guardar progreso y cargar partida.
- Resultado: JSON de estado.
- Reto: manejar archivo corrupto y recuperar estado seguro.

## Modulo 06 - Excepciones y depuracion guiada
- Meta: entender errores de runtime y solucionarlos.
- Resultado: modulo con manejo de errores practico.
- Reto: corregir 5 bugs sembrados y justificar cada correccion.

## Modulo 07 - Programacion orientada a objetos
- Meta: clases Jugador, Enemigo, Item, Partida.
- Resultado: logica encapsulada.
- Reto: extender con tipo nuevo de item sin romper compatibilidad.

## Modulo 08 - Testing basico
- Meta: pruebas unitarias para funciones y clases core.
- Resultado: set minimo de tests.
- Reto: escribir test que reproduzca un bug real y luego corregirlo.

## Modulo 09 - APIs y datos externos
- Meta: integrar una API util para enriquecer el proyecto.
- Resultado: feature externa desacoplada.
- Reto: reintentos y timeout con mensajes claros.

## Modulo 10 - Proyecto avanzado final
- Meta: entregar una aplicacion completa (juego o utilidad).
- Resultado: release funcional + documentacion + prueba de uso.
- Reto: demo final y defensa tecnica.

## 7) Contratos de aprendizaje por sesion

Cada sesion debe definir:
- entrada esperada del estudiante;
- salida esperada en terminal;
- errores tipicos esperables;
- criterio de aprobado.

Plantilla minima:
- Entrada:
- Salida esperada:
- Errores frecuentes:
- Pista 1:
- Pista 2:
- Solucion guiada (solo si se bloquea):

## 8) Criterios de aceptacion medibles

Se considera que el curso esta bien implementado si:

1. Cada modulo tiene al menos:
   - 1 ejemplo guiado ejecutable;
   - 1 reto con salida esperada;
   - 1 bloque de depuracion de errores.
2. El estudiante escribe codigo en cada clase (no solo lee).
3. El proyecto base crece en complejidad sin reiniciar desde cero.
4. El estudiante completa al menos **un** proyecto troncal elegido por el y, a lo largo del curso completo, queda expuesto a **ambas familias** (juego y no-juego) mediante **una** de estas opciones (elige el estudiante al inicio):
   - Opcion 1: proyecto troncal juego + mini proyecto utilitario corto;
   - Opcion 2: proyecto troncal utilidad + mini juego corto;
   - Opcion 3: un solo proyecto hibrido que combine ambas familias con partes claramente separadas.
5. Todo codigo del material inicial tiene comentarios claros y utiles.
6. Si el proyecto incluye ventana grafica (Pygame/Arcade), cumple el **Perfil visual** elegido por el estudiante (Modo A o Modo B) y las reglas comunes de **Directrices visuales y de escala** de la seccion 5 (proporcion, legibilidad, layout).
7. (Opcional Windows) Si el estudiante opta por entregable `.exe`, cumple la seccion **Entregable opcional: ejecutable `.exe` (Windows)** bajo Fase C (comando documentado, prueba fuera del IDE).

## 9) Definition of Done por fase

### Fase A lista
- [ ] Sesion 0 completada (Python + terminal + editor o plan de ejecucion por terminal).
- [ ] Modulos 1-4 con archivos iniciales y retos.
- [ ] Proyecto CLI funcional con puntos e inventario.
- [ ] Guia de feedback para errores comunes.

### Fase B lista
- [ ] Modulos 5-8 operativos.
- [ ] Persistencia + pruebas unitarias minimas.
- [ ] Registro de errores y checklist de debugging.

### Fase C lista
- [ ] Modulos 9-10 y especializacion.
- [ ] Proyecto final completo con demo.
- [ ] Rubrica de evaluacion final.
- [ ] (Opcional Windows) Ejecutable `.exe` generado con PyInstaller, probado fuera del IDE y documentado en README.

## 10) Orden de implementacion recomendado

1. Definir estructura minima de carpeta del curso y plan maestro.
2. Disenar Sesion 0 (ambientacion) con checklist y bifurcacion si/no.
3. Material inicial de modulos 01-03 con ejemplos ejecutables.
4. Banco de retos y salidas esperadas.
5. Guia de retroalimentacion por errores frecuentes.
6. Extensiones intermedias y avanzadas.
7. Proyecto final por ruta elegida.
8. (Material del curso) Guia corta PyInstaller -> `.exe` alineada a la politica **sin `venv`** (Sesion 0) y a la seccion de Fase C.

## 11) Riesgos y mitigacion

- Riesgo: entorno mal instalado (Python fuera de PATH, multiples versiones, permisos).
  - Mitigacion: Sesion 0 con checklist y comando de verificacion unico acordado.
- Riesgo: exceso de teoria.
  - Mitigacion: regla de 80/20 (80% codigo, 20% contexto).
- Riesgo: frustracion por errores tempranos.
  - Mitigacion: retos por niveles + pistas progresivas.
- Riesgo: saltos bruscos de dificultad.
  - Mitigacion: cada modulo reutiliza codigo previo.
- Riesgo: dependencia del instructor para corregir.
  - Mitigacion: protocolo de autocorreccion con salida esperada y checklist.
- Riesgo: instalaciones globales / `--user` sin `venv` chocan entre proyectos o versiones de la misma maquina.
  - Mitigacion: `requirements.txt` con rangos acotados; un interprete Python por curso acordado; reinstalacion explicita; plan B de segunda instalacion de Python dedicada (sin `venv`).
- Riesgo: PyInstaller / `.exe` bloqueado o borrado por antivirus (falso positivo) o SmartScreen en Windows.
  - Mitigacion: explicar en clase que es frecuente con binarios sin firma; probar `--onedir` primero; documentar en README; no exigir .exe si la politica del centro lo impide.

## 12) Extraccion y continuidad fuera de incubadora

Al extraer el proyecto a un workspace dedicado:

1. Copiar carpeta `proyectos/curso_python_practico/`.
2. Abrirla como raiz del nuevo workspace.
3. Implementar contenidos completos del curso siguiendo este plan.
4. Mantener este plan como documento vivo.
5. Crear codigo y artefactos de desarrollo solo en workspace extraido.

## 13) Checklist de completitud del plan

- [x] Objetivo y no-objetivos definidos.
- [x] Ruta de aprendizaje por fases definida.
- [x] Catalogo de proyectos investigado y priorizado.
- [x] Criterios de aceptacion medibles definidos.
- [x] Riesgos y mitigaciones definidos.
- [x] Orden de implementacion y handoff documentado.
- [x] Politica de dependencias **sin `venv`** documentada en Sesion 0.
- [x] Bloque 4 (sesiones 13-20) expandido con entregables y evidencias.
- [x] Guia de empaquetado opcional a `.exe` (Windows / PyInstaller) en Fase C.

## 14) Plan de sesiones (version operativa)

## Bloque 1 - Base absoluta (Sesion 0 + sesiones 1 a 4)

### Sesion 0
- Tema: ambientacion (Python, terminal, editor o ejecucion por terminal).
- Entregable: checklist de verificacion completo y comando de ejecucion acordado.
- Reto: resolver el primer error tipico de PATH o interprete equivocado.
- Evidencia: salida de version y `print('ok')` en terminal.

### Sesion 1
- Tema: variables, tipos primitivos y `print`.
- Entregable del estudiante: mini estado de personaje en terminal.
- Reto: corregir una operacion mal tipada (`str` + `int`).
- Evidencia: captura o pegado de salida correcta en terminal.

### Sesion 2
- Tema: operadores, conversiones, entrada por teclado.
- Entregable: menu simple con opciones numericas.
- Reto: validacion de opcion invalida sin romper el programa.
- Evidencia: ejecucion con 3 casos (correcto, invalido, borde).

### Sesion 3
- Tema: listas, tuplas, diccionarios.
- Entregable: inventario y configuracion del juego.
- Reto: agregar/remover items y actualizar recursos del jugador.
- Evidencia: impresion de estado antes/despues.

### Sesion 4
- Tema: condicionales y bucles.
- Entregable: ciclo principal con acciones repetibles.
- Reto: evitar bucle infinito por condicion mal definida.
- Evidencia: recorrido completo de 1 partida corta.

## Bloque 2 - Consolidacion (sesiones 5 a 8)

### Sesion 5
- Tema: funciones.
- Entregable: refactor de bloques repetidos a funciones.
- Reto: detectar y corregir parametros mal usados.

### Sesion 6
- Tema: manejo de errores (`try/except`) y depuracion.
- Entregable: flujo robusto ante datos de entrada invalidos.
- Reto: corregir 3 errores sembrados y justificar por que.

### Sesion 7
- Tema: archivos (JSON/TXT) y persistencia.
- Entregable: guardar/cargar progreso.
- Reto: manejar archivo faltante o corrupto.

### Sesion 8
- Tema: modularizacion inicial.
- Entregable: separar logica en modulos por responsabilidad.
- Reto: resolver import circular o nombre ambiguo.

## Bloque 3 - Intermedio (sesiones 9 a 12)

### Sesion 9
- Tema: POO basica.
- Entregable: clase `Jugador` y `Item`.
- Reto: extender comportamiento sin duplicar codigo.

### Sesion 10
- Tema: pruebas unitarias.
- Entregable: tests de reglas de negocio principales.
- Reto: test que falle por bug real y luego pase tras solucion.

### Sesion 11
- Tema: consumo de API y parseo JSON.
- Entregable: feature externa integrada al proyecto.
- Reto: timeout/reintentos y mensaje de error entendible.

### Sesion 12
- Tema: cierre de fase intermedia.
- Entregable: mini release estable.
- Reto: checklist de regresion de funcionalidades.

## Bloque 4 - Avanzado (sesiones 13 a 20)

Prerequisito comun: dependencias del proyecto final instaladas con la politica **sin `venv`** (ver Sesion 0). Antes de la sesion 15, el instructor confirma que `pygame`, `arcade`, `httpx`/`requests`, `fastapi`+`uvicorn`, etc., estan importables segun la ruta elegida.

### Sesion 13
- Tema: arquitectura por capas aplicada al proyecto final (dominio vs entrada/salida vs detalles tecnicos).
- Entregable: diagrama breve (ASCII o papel) + carpetas o modulos nombrados (`modelo`, `servicios`, `cli` / `ui`, `infra`) alineados al diagrama.
- Reto: mover una pieza de logica “pegada” a la UI o al main hacia una capa interna sin cambiar comportamiento observable.
- Evidencia: programa corre igual que antes + lista de imports entre capas sin ciclos nuevos.

### Sesion 14
- Tema: patrones de diseno utiles y pequenos (no catalogo academico): por ejemplo **Strategy** (modos de juego o politicas de precio), **Factory** simple (enemigos/items/comandos CLI), **State** (menu vs partida vs pausa).
- Entregable: al menos **dos** patrones distintos integrados en el codigo con nombres claros (clases o funciones de primera clase).
- Reto: sustituir un `if/elif` largo por polimorfismo o registro de estrategias sin romper tests existentes.
- Evidencia: diff acotado + tests en verde o checklist de regresion manual firmada.

### Sesion 15
- Tema: cimiento del **proyecto final** (ruta A juego 2D, B utilidad, C datos/API, o web FastAPI segun eleccion): entrypoint unico, configuracion minima, primera pantalla o primer comando usable.
- Entregable: esqueleto ejecutable (ventana vacia con loop o CLI con subcomandos o servidor con un endpoint `/health`); lista de dependencias en `requirements.txt` coherente con **pip install --user**.
- Reto: aislar constantes (tamano ventana, URLs, timeouts) en un modulo de config leido por el resto.
- Evidencia: captura de ejecucion + contenido de `requirements.txt` versionado.

### Sesion 16
- Tema: **nucleo jugable o nucleo util** del MVP (la mitad “imprescindible” del proyecto): mecanica principal, o flujo CLI principal, o lectura+transformacion+salida en ruta datos.
- Entregable: usuario puede completar un ciclo representativo (una partida corta, un flujo de datos, o 2-3 endpoints consumibles).
- Reto: eliminar acoplamiento directo a red o disco dentro del dominio (inyectar cliente o repositorio por parametro o constructor).
- Evidencia: demo grabada o transcripcion de terminal con pasos reproducibles.

### Sesion 17
- Tema: **logging** util: niveles (`DEBUG` en desarrollo, `INFO` en uso normal), formato consistente, salida a consola y opcional a archivo rotativo simple.
- Entregable: puntos de log en entradas/salidas criticas y en captura de excepciones de borde.
- Reto: correlacionar un fallo simulado con **una** linea de log identificable (ejercicio “romper y encontrar”).
- Evidencia: fragmento de log real ante error inyectado o sembrado.

### Sesion 18
- Tema: **hardening** proporcional: validacion de todas las entradas externas (argv, JSON, API, teclas), timeouts en red, mensajes de error accionables; **seguridad minima** (sin secretos en el repo; variables de entorno del sistema o archivo local ignorado en git cuando el material lo permita).
- Entregable: checklist de riesgos del proyecto (10 lineas max) + mitigacion implementada donde aplique.
- Reto: si la ruta incluye scraping o HTML fragil (`U4`), documentar respeto a ToS/robots y limitar frecuencia; preferir API oficial si existe.
- Evidencia: checklist completado + prueba manual de caso borde (timeout, 404, archivo ausente).

### Sesion 19
- Tema: **pulido y calidad**: refactor ligero, rendimiento “suficiente” (sin micro-optimizar), pruebas automatizadas existentes al dia, prueba de regresion manual del flujo principal; **opcional** empaquetado a `.exe` en Windows segun Fase C (PyInstaller, prueba fuera del IDE).
- Entregable: README operativo (como instalar con pip `--user`, como ejecutar, que hace el MVP); capturas o GIF opcional para juegos; si aplica `.exe`, seccion **Build Windows** con comando PyInstaller y nota de antivirus/SmartScreen.
- Reto: cerrar deuda: TODOs criticos, warnings obvios, consistencia de nombres en modulo publico; si hay .exe, que arranque en carpeta `dist` copiada a Escritorio sin depender del proyecto abierto en el editor.
- Evidencia: lista de casos de prueba manual pasados + resultado de tests si existen; si hubo build, evidencia de ejecucion del binario.

### Sesion 20
- Tema: **demo final** y **retro**: presentacion 5-10 min (problema, solucion, demo, limites); retrospectiva individual (que funciono, que no, siguiente objetivo de estudio en 3 bullets).
- Entregable: version etiquetada o commit de “release curso” + notas de demo.
- Reto: el estudiante explica **una** decision de diseno sin leer el codigo linea a linea (comprension).
- Evidencia: registro en seguimiento (fuera de incubadora) con enlace o hash de commit y feedback del instructor.

## 15) Menu de rutas de proyecto para el estudiante

El estudiante elige una ruta al final del bloque 2.

**Catalogo de partida:** usar la seccion **5) Catalogo de proyectos** (tablas `J1..J8` y `U1..U6`) y el bloque **J4+** para innovacion con mini-juegos.

### Como se toma la decision (obligatorio en la practica del curso)

1. El instructor presenta 3 a 6 opciones con:
   - dificultad estimada;
   - tiempo estimado;
   - prerequisitos;
   - riesgos tipicos.
   - (opcional) preguntar si quiere **fusion de generos** (ej. Snake + bonus shooter + bonus breakout con HP) y anotar 1-3 ideas propias del estudiante.
   - perfil visual: **Modo A** vs **Modo B** (segun seccion 5).
2. El estudiante elige **una** ruta principal y define MVP en 5 lineas.
3. Si el MVP es demasiado grande, se recorta con acuerdo del estudiante (no se impone otro proyecto sin su consentimiento).

### Ruta A - Juego (Snake avanzado)

Propuesta por defecto del curso: `J4` + innovacion opcional `J4+` si el estudiante lo desea.  
Si el estudiante prefiere otro juego de la tabla `J1..J8`, se mantiene la misma ruta A pero se renombran entregables y retos para ajustarse a esa mecanica.

Objetivo:
- construir un juego completo con:
  - score;
  - objetivos por nivel;
  - power-ups;
  - variantes de snake (velocidad, resistencia, control).

Incrementos minimos:
1. Movimiento y colision base.
2. Puntuacion y game over.
3. Niveles y dificultad progresiva.
4. Power-ups y sistema de recompensas.
5. Pulido final y pruebas.
6. (Opcional Windows) Empaquetado a `.exe` con PyInstaller cuando el MVP sea estable.

### Ruta B - Utilidad (Productividad real)

Opciones:
- `U1` gestor de tareas CLI pro;
- `U2` organizador de archivos inteligente;
- `U4` monitor de cambios web con alertas (o `U3` si el estudiante prefiere APIs publicas).

Incrementos minimos:
1. Caso de uso base funcional.
2. Persistencia y configuracion.
3. Manejo de errores y logging.
4. Pruebas y empaquetado basico (incluye opcion `.exe` en Windows para compartir la utilidad sin Python instalado).
5. (Opcional Windows) `.exe` con PyInstaller si el flujo es principalmente local/CLI o ventana auxiliar.

### Ruta C - Datos/API

Opciones:
- `U3` weather dashboard CLI;
- analizador de gastos personales (derivado de `U4` con datos locales exportados);
- `U4` monitor de precios con API/web.

Incrementos minimos:
1. ingestion de datos;
2. transformacion/validacion;
3. salida util para usuario;
4. automatizacion de ejecucion.
5. (Opcional Windows) Si el entregable es una herramienta CLI de uso frecuente, considerar `.exe` con PyInstaller; si el foco es pipelines o notebooks, puede omitirse.

## 16) Protocolo de feedback al estudiante (obligatorio)

Orden de intervencion:
1. Pedir salida real de terminal + fragmento de codigo.
2. Identificar tipo de error (sintaxis, logica, datos, estado).
3. Dar 1 pista concreta (sin resolverle todo).
4. Si falla de nuevo, dar 2da pista con ejemplo parcial.
5. Solo al bloqueo real: proponer correccion exacta y explicada.

Regla pedagogica:
- Se prioriza que el estudiante descubra el error.
- La correccion directa es ultimo recurso.

## 17) Rubrica de evaluacion por modulo

Cada modulo se evalua sobre 100:
- 35 pts: funcionamiento (cumple salida esperada).
- 20 pts: comprension (explica que hizo y por que).
- 15 pts: calidad minima (nombres, orden, legibilidad).
- 15 pts: depuracion (detecta y corrige errores).
- 15 pts: presentacion y UX (solo si el modulo entrega UI/2D; si no aplica, esos puntos se reparten 50/50 entre funcionamiento y comprension).  
  - En **Modo A** se evalua pulido con sprites/tileset coherente.  
  - En **Modo B** se evalua claridad visual con primitivas (paleta, proporciones, HUD), sin exigir sprites.

Escala sugerida:
- 90-100: domina y puede extender.
- 70-89: cumple bien, requiere pulido.
- 50-69: base parcial, reforzar.
- <50: repetir modulo con apoyo.

## 18) Criterio de avance entre fases

- No avanzar de fase si no hay evidencia de ejecucion real.
- El estudiante debe completar al menos 80% de los retos nucleares.
- Debe resolver, sin ayuda directa, al menos 1 bug por modulo en bloque 2.

## 19) Backlog de mejora continua del curso

- [ ] Definir banco de errores frecuentes por modulo (top 10).
- [ ] Definir set de retos extra para estudiantes rapidos.
- [ ] Definir version intensiva (menos sesiones, misma cobertura minima).
- [ ] Definir version extendida (mas practica guiada).
- [ ] Definir plantilla de retro semanal para seguimiento individual.
