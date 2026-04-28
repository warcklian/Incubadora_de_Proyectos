# Curso MQL5 Practico Plan Maestro

**Fecha:** 2026-04-25  
**Estado:** listo para handoff de diseno e implementacion fuera de incubadora

## 1) Contexto y objetivo

Disenar un curso practico de **MQL5** para que el estudiante pase de cero a construir, probar y desplegar sistemas de trading automatizado en MetaTrader 5 con criterio tecnico y control de riesgo.

### Objetivos principales

- Aprender MQL5 escribiendo **Expert Advisors (EA)**, indicadores y scripts desde la primera fase.
- Entender el ciclo completo: idea -> implementacion -> backtest -> optimizacion -> validacion -> despliegue controlado.
- Formar habitos de seguridad operativa: gestion de riesgo, limites por sesion y control de errores en tiempo real.

### No-objetivos

- No prometer rentabilidad garantizada ni estrategias infalibles.
- No reemplazar asesoria financiera ni regulatoria local.
- No convertir el curso en teoria de mercado sin ejecucion de codigo en MT5.

---

## 2) Perfil del estudiante y supuestos

- Perfil: principiante/intermedio en programacion o trading discrecional que quiere automatizar.
- Entorno base: Windows con **MetaTrader 5** y **MetaEditor** instalados.
- Cuenta: demo obligatoria en fase inicial; real solo en fase avanzada y con controles de riesgo habilitados.

### 2.2 Perfiles de entrada (las 3 variantes)

El curso se imparte en 3 rutas de entrada segun perfil del estudiante. Comparten base tecnica del libro, pero cambian enfasis, ejercicios y rubrica.

#### Ruta A - Trader discrecional que quiere automatizar

- Enfoque: traducir reglas manuales a condiciones ejecutables y auditables.
- Prioridad de aprendizaje:
  1. reglas de entrada/salida y filtros de sesion;
  2. gestion de riesgo y protecciones de perdida;
  3. backtest/forward test con lectura critica de metricas.
- Entregable final recomendado: EA de estrategia conocida por el estudiante (tendencial o reversa) con diario de resultados.
- Riesgo principal: sesgo de confirmacion al evaluar resultados.
- Mitigacion: comparacion obligatoria in-sample vs out-of-sample.

#### Ruta B - Programador que quiere entrar a trading

- Enfoque: dominar dominio de mercado sin perder buenas practicas de software.
- Prioridad de aprendizaje:
  1. estructura del mercado (simbolo, spread, sesiones, ejecucion);
  2. API de trading MQL5 (`CTrade`, posiciones, ordenes, historial);
  3. controles de riesgo como contrato tecnico obligatorio.
- Entregable final recomendado: EA modular con tests de funciones de senal y validadores de riesgo.
- Riesgo principal: codificar mucho sin validar supuestos de mercado.
- Mitigacion: cada iteracion exige backtest breve y reporte.

#### Ruta C - Quant basico con backtesting riguroso

- Enfoque: metodologia experimental y robustez estadistica.
- Prioridad de aprendizaje:
  1. calidad de datos y construccion de muestras;
  2. diseno de experimentos y optimizacion sin sobreajuste;
  3. analisis de estabilidad por simbolo, timeframe y periodo.
- Entregable final recomendado: informe tecnico con EA, rejilla de parametros y criterio de seleccion reproducible.
- Riesgo principal: sobreoptimizar por ruido historico.
- Mitigacion: validacion walk-forward y limites de complejidad de parametros.

### 2.1 Sesion 0 (setup obligatorio)

- [ ] Instalacion de MT5 y acceso a MetaEditor.
- [ ] Compilar un archivo `.mq5` minimo sin errores.
- [ ] Ejecutar Strategy Tester con un EA de ejemplo.
- [ ] Confirmar simbolo, timeframe, spread y datos historicos disponibles.

**Criterio de cierre Sesion 0:** el estudiante compila y ejecuta un EA basico en backtest y registra captura de resultados.

---

## 3) Enfoque didactico

### Metodo por sesion

1. Contexto corto de mercado y problema tecnico.
2. Implementacion guiada del bloque MQL5.
3. Reto incremental con una variante funcional.
4. Verificacion en backtest o visual mode.
5. Retroalimentacion por logs y metricas del tester.

### Politica de correccion

- Pistas primero (logs, valores, condiciones de entrada/salida).
- Correccion directa solo si hay bloqueo tecnico persistente.
- Todo ajuste debe volver a pasar por prueba ejecutada.

### 3.1 Base curricular del libro `mql5book.html`

El curso toma como esqueleto el libro **MQL5 Programming for Traders** y organiza el avance por sus 7 partes:

- Part 1: introduccion a MQL5 y entorno de desarrollo.
- Part 2: fundamentos del lenguaje.
- Part 3: programacion orientada a objetos.
- Part 4: APIs comunes (strings, arrays, archivos, tiempo, entorno).
- Part 5: creacion de programas MQL5 (scripts, servicios, series, indicadores, timer, charts).
- Part 6: automatizacion de trading (instrumentos, cuenta, EAs, testing/optimization).
- Part 7: herramientas avanzadas (resources, custom symbols, economic calendar, cryptography, network, SQLite, Python, OpenCL).

Regla de diseno del curso: cada modulo operativo debe poder trazarse a una parte del libro y cerrar con evidencia ejecutable.

### 3.2 Uso del manual `Manual de referencia del lenguaje MQL5 unprotected.html`

El manual de referencia se usa como fuente operativa para detalle de API y contratos tecnicos. Complementa el libro asi:

- **Libro (`mql5book.html`)**: progresion didactica y orden de aprendizaje.
- **Manual de referencia**: firma exacta de funciones, constantes, estructuras, eventos y codigos de error.

Areas del manual que se integran al curso:

- Bases del lenguaje: tipos, operaciones, operadores, funciones, variables, preprocesador, POO.
- Constantes y estructuras: graficos, objetos, indicadores, trading, calendario economico.
- Programas/eventos: ciclo de ejecucion, eventos de terminal, permisos de trading.
- Funciones por dominio: comunes, arrays, strings, tiempo, archivos, charts, indicadores, trading, tester, red, criptografia, SQLite, recursos.
- Errores: codigos de servidor, compilador y runtime para diagnostico guiado.

Regla docente: toda sesion que introduzca API nueva debe citar al menos 1 bloque del manual y dejar ejemplo reproducible.

### 3.3 Uso de `MQL5 Book Include Reference.html` (wrappers reutilizables)

Este documento complementa el manual con una referencia concreta de includes del libro en `\MQL5\Include\Mql5Book\`.
Se adopta como base para acelerar implementacion y estandarizar estilo en ejercicios.

Includes clave a usar en el curso:

- `Trade.mqh` (`CTrade`): apertura/cierre/modificacion de posiciones y ordenes.
- `Pending.mqh` (`CPending`): consulta/gestion de ordenes pendientes por ticket y tipo.
- `Price.mqh` (`CBars` + helpers de precio): acceso consistente a OHLC, Bid/Ask, spread y stop level.
- `MoneyManagement.mqh`: calculo/verificacion de volumen por riesgo y conversion stop-price/points.
- `Trailing.mqh` (`CTrailing`): trailing stop y break-even reutilizable.
- `Timer.mqh` (`CTimer`, `CNewBar`): filtros horarios y logica por nueva vela.
- `Indicators.mqh` (`CIndicator`, `CiMA`, `CiRSI`, `CiStochastic`, `CiBollinger`, `CiMACD`, `CiSAR`, `CiADX`): inicializacion y lectura uniforme de indicadores.

Regla tecnica:

- Priorizar wrappers del include reference para MVP y pruebas.
- Si se usa API nativa directa en lugar de wrapper, documentar motivo tecnico en la sesion.

### 3.4 Uso de `...by Mashnin.html` (enfoque avanzado de indicadores y EAs)

El material de Mashnin se incorpora como complemento avanzado, especialmente para:

- estructura de indicadores (propiedades, parametros de entrada, handles);
- flujo completo `OnInit` / `OnDeinit` / `OnCalculate`;
- objetos graficos y eventos de grafico (`OnChartEvent`);
- arquitectura OOP para experts e indicadores;
- testing de experts, evaluacion de eficiencia y money management;
- uso de MQL5 Wizard y optimizacion con algoritmos geneticos.

Regla de integracion:

- Usar este material desde mitad de curso (bloques 3 y 4).
- No duplicar teoria basica: se aprovecha para profundizar en patrones de diseno y validacion avanzada.

### 3.5 Uso de `Neural Networks with Python (2023).html` (track IA opcional)

Este material se usa como complemento para la ruta C (quant basico) y como extension voluntaria de A/B.
No reemplaza el nucleo MQL5: se limita a modelos para analitica de senales y filtros de decision.

Temas aprovechables para el curso MQL5:

- preprocesamiento de datos y particion train/validation/test;
- modelos para series temporales (`RNN`, `LSTM`, `GRU`);
- regularizacion y ajuste de hiperparametros;
- criterios de evaluacion y control de sobreajuste;
- pipeline de inferencia fuera de MT5 (Python) + consumo de resultados en EA.

Reglas de integracion:

- aplicar en bloque 4 (labs avanzados), despues de dominar testing/optimizacion del EA clasico;
- usar IA como filtro auxiliar de senal, no como "caja negra" unica sin control de riesgo;
- exigir comparacion objetiva: EA base vs EA+filtro IA en out-of-sample.

---

## 4) Arquitectura curricular por fases

## Fase A - Fundamentos MQL5 y ciclo de eventos

Competencias:
- Estructura de un EA (`OnInit`, `OnTick`, `OnDeinit`).
- Variables, funciones, arrays, enums y tipos de datos de MQL5.
- Acceso a precios, ticks, velas e informacion del simbolo.

Entregable:
- EA "Hola Mercado" que imprime estado, spread, hora y condicion simple de entrada.

## Fase B - Estrategias basicas y ejecucion de ordenes

Competencias:
- Apertura/cierre/modificacion de posiciones con `CTrade`.
- Reglas de entrada/salida basadas en indicadores nativos.
- Stop Loss, Take Profit y trailing simple.

Entregable:
- EA de cruce de medias con control de una posicion por simbolo.

## Fase C - Backtesting, optimizacion y robustez

Competencias:
- Strategy Tester (single test, visual, optimization).
- Parametros `input` y diseño de experimentos.
- Analisis de metricas: profit factor, drawdown, numero de operaciones, expected payoff.

Entregable:
- Informe de optimizacion con parametros elegidos y justificacion.

## Fase D - Produccion controlada y mantenimiento

Competencias:
- Reglas de riesgo diario/semanal.
- Logging estructurado y manejo de errores de trading.
- Versionado de estrategia y checklist de despliegue.

Entregable:
- EA listo para cuenta demo persistente con protocolo de monitoreo.

---

## 5) Modulos operativos (ruta sugerida 20 sesiones)

### Bloque 1 - Libro Part 1 y Part 2 (sesiones 1-6)

1. Entorno MT5/MetaEditor: editar, compilar, ejecutar, depurar.
2. Estructura de programas MQL5: scripts, indicadores, EAs, servicios.
3. Tipos de datos, variables, arrays, expresiones y conversion de tipos.
4. Flujo de control, funciones, parametros y preprocesador.
5. Entrada/salida de datos y formatos de log.
6. Debugging sistematico: errores de compilacion y runtime.

### Bloque 2 - Libro Part 3 y Part 4 (sesiones 7-11)

7. POO en MQL5: structs, clases, interfaces, plantillas.
8. APIs nucleares: strings, arrays, simbolos y funciones matematicas.
9. Archivos, variables globales del terminal y funciones de tiempo.
10. Entorno de ejecucion MQL5 y eventos (`OnInit`, `OnTick`, `OnTimer`, `OnDeinit`).
11. Matrices/vectores y utilidades para calculo cuantitativo basico.

### Bloque 3 - Libro Part 5 y Part 6 (sesiones 12-17)

12. Timeseries (`CopyRates`, `CopyTicks`) y preparacion de datos para estrategia.
13. Indicadores custom y consumo de indicadores integrados (`iMA`, `iRSI`, `iATR`, `CopyBuffer`).
14. Charts, objetos graficos y eventos interactivos.
15. Trading automation: `CTrade`, posiciones, ordenes, magic number y filtros de ejecucion.
16. Informacion de cuenta, instrumentos, Market Watch y profundidad de mercado.
17. Strategy Tester: backtest reproducible, optimizacion y seleccion de parametros robusta.

### Bloque 4 - Libro Part 7 (sesiones 18-20 + labs optativos)

18. Herramientas avanzadas I: recursos, custom symbols, economic calendar.
19. Herramientas avanzadas II: network functions, cryptography y SQLite.
20. Integracion final: EA modular con opcion de extension Python/OpenCL y defensa tecnica.

### Labs optativos (track avanzado)

- Lab A: wrapper de base de datos SQLite para bitacora de trades y metricas.
- Lab B: consumo de API externa con funciones de red y fallback seguro.
- Lab C: integracion Python para analitica fuera de linea.
- Lab D: OpenCL para aceleracion de calculo (solo si hardware y entorno lo permiten).
- Lab E: indicador avanzado con `OnCalculate`, objetos graficos y alertas `PlaySound`.
- Lab F: EA OOP con senales modulares y evaluacion de eficiencia en tester.
- Lab G: pipeline LSTM/GRU en Python para clasificacion de contexto de mercado (sin ejecutar ordenes directas).
- Lab H: EA MQL5 que consume salida del modelo IA como filtro adicional de entrada/salida.

## 5.2 Ajuste de sesiones por ruta de entrada

- Ruta A (trader discrecional): reforzar sesiones 15-17 y 13 (indicadores) con mas casos de ejecucion realista.
- Ruta B (programador): reforzar sesiones 7-11 (POO/APIs/entorno) y 15 (arquitectura de EA robusto).
- Ruta C (quant basico): reforzar sesiones 12, 17, 19 y labs A/C para trazabilidad de datos y analitica.

## 5.3 Mapa de consulta rapida del manual por bloque

- Bloque 1 (sesiones 1-6): bases del lenguaje, operadores, funciones, variables, preprocesador, errores de compilacion.
- Bloque 2 (sesiones 7-11): POO, constantes y estructuras de entorno, arrays/strings/tiempo/archivos.
- Bloque 3 (sesiones 12-17): timeseries, indicadores, charts/objetos, constantes y estructuras comerciales, simulacion.
- Bloque 4 (sesiones 18-20): recursos, red, criptografia, SQLite, calendario economico, integraciones avanzadas.

## 5.3.1 Mapa de includes por bloque (book include reference)

- Bloque 1: `Price.mqh`, `Timer.mqh` (base de datos de mercado y control temporal).
- Bloque 2: `Indicators.mqh`, `Price.mqh` (lectura de series e indicadores con clases).
- Bloque 3: `Trade.mqh`, `Pending.mqh`, `MoneyManagement.mqh`, `Trailing.mqh`.
- Bloque 4: combinacion modular de todos los includes para proyecto final y hardening.

## 5.3.2 Mapa Mashnin por bloque (enfoque avanzado)

- Bloque 2: base de indicador (propiedades, `OnCalculate`, handles).
- Bloque 3: objetos graficos, `OnChartEvent`, estructura general de expert y variante OOP.
- Bloque 4: testing avanzado, money management/eficiencia, wizard y algoritmos geneticos.

## 5.3.3 Mapa IA por bloque (Neural Networks with Python)

- Bloque 3 (preparacion): dataset de series, features basicas y validacion temporal.
- Bloque 4 (ejecucion): entrenamiento de `LSTM/GRU`, evaluacion out-of-sample e integracion de filtro IA en EA.

## 5.4 Cheat sheet operativo por tema (manual + practica)

| Tema | Funciones/elementos MQL5 clave | Error tipico | Prueba minima por sesion |
|---|---|---|---|
| Ciclo de vida EA | `OnInit`, `OnTick`, `OnDeinit`, `OnTimer`, `EventSetTimer`, `EventKillTimer` | No liberar timer o recursos al salir | Compilar y verificar logs de init/tick/deinit en tester visual |
| Datos de mercado | `SymbolInfoDouble`, `SymbolInfoInteger`, `_Symbol`, `_Point`, `_Digits` | Usar simbolo equivocado o precision incorrecta | Imprimir spread, point y digits; validar con panel del simbolo |
| Series y ticks | `CopyRates`, `CopyTicks`, `iTime`, `iOpen`, `iClose` | Desfase de indices y uso incorrecto de series | Comparar valores copiados vs grafico en 10 velas consecutivas |
| Indicadores integrados | `iMA`, `iRSI`, `iATR`, `CopyBuffer`, `IndicatorRelease` | Buffer sin datos o handle no validado | Crear handle, leer buffer y validar contra indicador en chart |
| Trading basico | `CTrade`, `Buy`, `Sell`, `PositionSelect`, `PositionGetDouble` | Abrir orden sin validar contexto de mercado | Ejecutar compra/venta en demo y confirmar posicion/historial |
| Solicitud comercial detallada | `MqlTradeRequest`, `MqlTradeResult`, `OrderSend`, `OrderCheck` | Campos incompletos en request o retcode ignorado | Loggear `retcode` y confirmar reaccion del EA ante rechazo |
| Riesgo y protecciones | `input` de lote/SL/TP, `AccountInfoDouble`, `PositionsTotal` | Sobreexposicion por no limitar posiciones | Simular 2 entradas seguidas y bloquear segunda por regla |
| Historial y auditoria | `HistorySelect`, `HistoryDealGet*`, `HistoryOrderGet*` | Rango temporal mal definido en consultas | Extraer deals del dia y validar conteo con historial terminal |
| Charts y objetos | `ObjectCreate`, `ObjectSetInteger`, `ObjectSetDouble`, `ChartID`, `ChartRedraw` | Objetos huérfanos o no visibles por propiedades incorrectas | Dibujar linea/label y borrar al finalizar sesion |
| Archivos y persistencia | `FileOpen`, `FileWrite`, `FileRead`, `FileClose`, flags de archivo | Ruta/modo de archivo incorrecto y lecturas corruptas | Guardar 5 eventos de trade y reabrir archivo para verificacion |
| Errores y diagnostico | `_LastError`, `GetLastError`, `ResetLastError`, `PrintFormat` | No resetear/registrar error tras fallo | Forzar fallo controlado y registrar codigo + mensaje accionable |
| Strategy Tester | `TesterStatistics`, `TesterStop`, modos de test/optimization | Sobreajuste por evaluar solo un periodo | Ejecutar test in-sample + out-of-sample y comparar metricas |
| Red y servicios externos | `WebRequest` (si habilitado), timeouts, parseo de respuesta | Bloqueo por permisos de URL no configurados | Configurar URL permitida y validar request/respuesta controlada |
| SQLite y datos locales | API de base de datos MQL5 (SQLite) | Operar sin validar apertura/transaccion | Insertar/leer bitacora minima y validar integridad de filas |
| Criptografia y seguridad | `CryptEncode`, `CryptDecode` | Almacenar datos sensibles en claro | Cifrar/descifrar payload de prueba y validar resultado |
| Integracion Python/OpenCL | Soporte nativo segun terminal y entorno | Dependencia de entorno no documentada | Ejecutar script/lab minimo y dejar checklist de prerequisitos |
| Wrappers de include Mql5Book | `CTrade`, `CPending`, `CBars`, `CTrailing`, `CTimer`, `CNewBar`, `CiMA/CiRSI/...` | Mezclar wrappers y API directa sin criterio consistente | Implementar 1 EA usando solo wrappers del include reference |
| Indicadores avanzados (Mashnin) | `OnCalculate`, handles, objetos, `OnChartEvent`, `PlaySound` | Indicador sin control de buffers/eventos o con objetos huerfanos | Publicar indicador con senales visuales + alerta + limpieza en `OnDeinit` |
| Testing avanzado (Mashnin) | Tester, MQL5 Wizard, optimizacion genetica, metricas de eficiencia | Elegir set optimo sin validar estabilidad | Comparar 2-3 corridas (normal/genetica) y justificar seleccion final |
| IA para series temporales (NN Python) | preprocesado temporal, `LSTM/GRU`, regularizacion, tuning | fuga de datos (leakage) o validacion no temporal | Entrenar modelo con split temporal y reportar metricas en validacion/out-of-sample |
| Integracion IA + EA | salida de modelo como filtro de senal, umbral de confianza, fallback clasico | depender solo del modelo sin control de riesgo | Comparar EA base vs EA+IA con mismo periodo y reglas de riesgo |

## 5.5 Plantilla de evaluacion semanal (instructor/estudiante)

Usar esta plantilla al cierre de cada semana para cualquier ruta (A/B/C).  
Objetivo: medir avance tecnico real, calidad de ejecucion y control de riesgo.

### 5.5.1 Encabezado de control

- Semana:
- Ruta del estudiante: (A trader / B programador / C quant)
- Sesiones cubiertas:
- Modulos del libro cubiertos (Partes 1-7):
- Build o version del EA evaluado:
- Entorno de prueba: (demo/tester, simbolo, timeframe, periodo)

### 5.5.2 Checklist tecnico semanal

- [ ] Compila sin errores ni warnings criticos.
- [ ] Evidencia de ejecucion real (tester o demo) adjunta.
- [ ] Manejo de errores implementado (`GetLastError`/logs claros).
- [ ] Riesgo minimo aplicado (SL/TP + limite de posicion o perdida).
- [ ] API nueva de la semana validada contra manual de referencia.
- [ ] Resultado reproducible por otro instructor/compañero.

### 5.5.3 Rubrica de calificacion (100 puntos)

| Criterio | Peso | Regla de evaluacion |
|---|---:|---|
| Implementacion funcional | 30 | Cumple comportamiento esperado y no rompe flujo previo |
| Calidad tecnica del codigo | 20 | Modularidad, legibilidad, parametros `input`, sin hardcode critico |
| Validacion y pruebas | 20 | Backtest/demo ejecutado con evidencia y criterio reproducible |
| Riesgo y robustez | 20 | Controles operativos activos y manejo de errores consistente |
| Uso correcto de referencia | 10 | Cita del manual/libro aplicada a API/decision tecnica |

### 5.5.4 Registro de incidencias semanales

| Tipo | Descripcion | Severidad (Alta/Media/Baja) | Accion correctiva | Fecha objetivo |
|---|---|---|---|---|
| Compilacion |  |  |  |  |
| Runtime |  |  |  |  |
| Trading logico |  |  |  |  |
| Riesgo |  |  |  |  |
| Datos/backtest |  |  |  |  |

### 5.5.5 Decision de avance

- Estado semanal: (Aprobado / Aprobado con observaciones / Requiere refuerzo)
- Motivo breve:
- Acciones obligatorias antes de avanzar:
  - [ ] Accion 1
  - [ ] Accion 2
  - [ ] Accion 3

### 5.5.6 Evidencias minimas a conservar

- Captura o reporte de tester/demo de la semana.
- Log con al menos un caso normal y un caso de error.
- Extracto de parametros evaluados (`input`) y resultado.
- Nota corta de aprendizaje: que funciono, que fallo, que se ajustara.

## 5.6 Plantilla de reporte de optimizacion genetica (cierre de cohorte)

Usar esta plantilla cuando se ejecute optimizacion genetica en MT5.  
Objetivo: evitar sobreajuste y documentar decision tecnica reproducible.

### 5.6.1 Metadatos del experimento

- Estrategia / EA:
- Version del EA:
- Ruta del estudiante (A/B/C):
- Simbolo(s):
- Timeframe:
- Broker demo y tipo de cuenta:
- Periodo in-sample:
- Periodo out-of-sample:
- Fecha de ejecucion:

### 5.6.2 Configuracion de optimizacion

- Modo: (completo / genetico)
- Funcion objetivo usada:
- Parametros optimizados (rango, paso):
  - Parametro 1:
  - Parametro 2:
  - Parametro 3:
- Restricciones activas:
  - [ ] Max drawdown %
  - [ ] Min operaciones
  - [ ] Limite spread/slippage simulado
  - [ ] Filtro horario/calendario

### 5.6.3 Resultados principales (top 3 sets)

| Rank | Parametros clave | Net Profit | Profit Factor | Max Drawdown % | Trades | Expected Payoff |
|---|---|---:|---:|---:|---:|---:|
| 1 |  |  |  |  |  |  |
| 2 |  |  |  |  |  |  |
| 3 |  |  |  |  |  |  |

### 5.6.4 Validacion de robustez

- Walk-forward ejecutado: (si/no)
- Estabilidad por subperiodos: (alta/media/baja)
- Estabilidad por simbolo alterno: (alta/media/baja/no aplica)
- Sensibilidad de parametros (vecindario del optimo): (alta/media/baja)
- Resultado out-of-sample respecto a in-sample (% retencion de rendimiento):

### 5.6.5 Criterios de descarte automatico

- [ ] Drawdown supera umbral definido.
- [ ] Menos de operaciones minimas acordadas.
- [ ] Gran degradacion out-of-sample (por ejemplo, retencion < umbral acordado).
- [ ] Parametros no plausibles operativamente (demasiado ajustados al ruido).
- [ ] Dependencia de condiciones irrepetibles (spread/latencia no realistas).

### 5.6.6 Decision final del set ganador

- Set seleccionado:
- Motivo tecnico principal:
- Riesgos abiertos:
- Ajustes obligatorios antes de pasar a demo continua:
  - [ ] Ajuste 1
  - [ ] Ajuste 2
  - [ ] Ajuste 3

### 5.6.7 Evidencia obligatoria adjunta

- Reporte/export del tester (optimizing + single run final).
- Captura de tabla de optimizacion y grafica de balance/equity.
- Log de parametros finales usados en forward test.
- Nota de comparacion: optimizacion genetica vs ejecucion no optimizada.

## 5.7 Plantilla minima de dataset para Lab G (IA series temporales)

Objetivo: estandarizar exportacion desde MT5 y consumo en Python para entrenamiento `LSTM/GRU` sin leakage.

### 5.7.1 Esquema minimo de columnas

| Columna | Tipo | Descripcion |
|---|---|---|
| `timestamp` | datetime | Fecha/hora de la vela o tick normalizado a zona horaria definida |
| `symbol` | string | Simbolo (ej. EURUSD) |
| `timeframe` | string | Marco temporal (`M5`, `M15`, `H1`, etc.) |
| `open` | float | Precio de apertura |
| `high` | float | Maximo |
| `low` | float | Minimo |
| `close` | float | Cierre |
| `tick_volume` | float/int | Volumen de ticks |
| `spread` | float/int | Spread en puntos |
| `ret_1` | float | Retorno simple/log del siguiente paso definido |
| `feat_1..feat_n` | float | Features tecnicas derivadas (ej. RSI, ATR, pendiente MA) |
| `target` | int/float | Etiqueta objetivo (clasificacion o regresion) |

### 5.7.2 Reglas de construccion de features/target

- Features solo con informacion disponible hasta `t` (sin mirar `t+1`).
- `target` definido con horizonte explicito (ej. retorno en `t+1` o `t+N`).
- Registrar en cabecera del experimento:
  - horizonte de prediccion;
  - umbral de clasificacion;
  - transformacion aplicada (log-return, z-score, etc.).

### 5.7.3 Ventana temporal recomendada

- Ventana de entrada base: 32-128 pasos (segun timeframe y estrategia).
- Paso de muestreo: fijo por cohorte (sin mezclar granularidades en un mismo experimento inicial).
- Evitar huecos: marcar o filtrar periodos sin mercado (sesiones cerradas/noticias extremas segun politica).

### 5.7.4 Split temporal obligatorio

- Train: tramo historico inicial.
- Validation: tramo intermedio (para tuning).
- Test (out-of-sample): tramo final sin tocar en ajuste.
- Prohibido mezclar observaciones futuras en train/validation (no shuffle global en series).

### 5.7.5 Formato de exportacion y rutas

- Formato recomendado: `CSV UTF-8` o `Parquet` (si pipeline lo soporta).
- Nomenclatura sugerida:
  - `dataset_<symbol>_<timeframe>_<from>_<to>.csv`
  - `meta_<symbol>_<timeframe>_<from>_<to>.json`
- El archivo `meta` debe incluir: version de script exportador, columnas, transformaciones y fecha de generacion.

### 5.7.6 Checklist rapido de validacion del dataset

- [ ] Orden temporal ascendente sin duplicados de `timestamp`.
- [ ] No hay NaN no justificados en columnas criticas.
- [ ] `target` calculado despues de cerrar features del instante `t`.
- [ ] Split train/validation/test sin solapamiento temporal.
- [ ] Muestras suficientes por clase (si clasificacion).

## 5.1 Matriz de trazabilidad libro -> curso

| Parte del libro | Temas del libro | Sesiones del curso |
|---|---|---|
| Part 1 | Editing/compiling/running, wizard, first program, input/output, debugging | 1-2, 5-6 |
| Part 2 | Types, variables, arrays, expressions, conversion, statements, functions, preprocessor | 3-4 |
| Part 3 | Structures/unions, classes/interfaces, templates | 7 |
| Part 4 | Strings/symbols, arrays, math, files, globals, time, execution environment, matrices/vectors | 8-11 |
| Part 5 | Scripts/services, timeseries, custom indicators, timer, charts, graphical objects, chart events | 12-14 |
| Part 6 | Market Watch, depth of market, account info, EAs, testing and optimization | 15-17 |
| Part 7 | Resources, custom symbols, economic calendar, cryptography, network, SQLite, Python, OpenCL | 18-20 + labs |

---

## 6) Contratos tecnicos del curso

### Entradas minimas por EA

- Simbolo y timeframe definidos.
- Parametros `input` para riesgo, SL/TP y filtros.
- Estado de mercado disponible (ticks/historico).

### Salidas observables

- Operaciones registradas en historial del tester.
- Logs con eventos clave (entrada, salida, error, bloqueo por riesgo).
- Reporte de backtest con metricas base.

### Criterios de calidad del codigo

- Funciones cortas con responsabilidad unica.
- Parametros magic number y comentarios de bloque tecnico.
- Evitar valores "magicos" hardcodeados sin input configurable.

---

## 7) Criterios de aceptacion medibles

Se considera implementado correctamente cuando:

1. Cada modulo tiene ejemplo ejecutable y reto verificable.
2. El estudiante entrega al menos **dos EAs funcionales**:
   - uno de estrategia tendencial;
   - uno con filtro adicional (volatilidad/sesion).
3. Existe evidencia de pruebas en distintos rangos temporales.
4. Los EAs incluyen controles minimos de riesgo (SL/TP y limite de posiciones).
5. El proyecto final incluye bitacora de cambios y resultados.
6. Existe trazabilidad explicita de sesiones contra Partes 1-7 del libro base.
7. El estudiante completa al menos un laboratorio avanzado de Part 7 (o documenta por que se pospone).
8. El proyecto final declara explicitamente a cual ruta (A, B o C) pertenece y cumple su entregable esperado.
9. Cada bloque del curso incluye evidencia de consulta del manual para APIs y errores criticos usados en ejercicios.
10. El proyecto final reutiliza al menos 4 includes del `Mql5Book` con justificacion de arquitectura.
11. Se entrega al menos 1 indicador avanzado (tipo Mashnin) con `OnCalculate` + eventos de grafico.
12. El reporte final incluye comparativa de testing estandar vs optimizacion genetica.
13. Si se activa track IA, se documenta split temporal, metricas y comparativa EA base vs EA+IA.

---

## 8) Definition of Done por fase

### Fase A lista
- [ ] Setup completo y primera compilacion sin errores.
- [ ] EA base ejecuta logs coherentes en backtest.

### Fase B lista
- [ ] Estrategia abre/cierra operaciones segun reglas.
- [ ] Parametros `input` permiten ajustar comportamiento.

### Fase C lista
- [ ] Backtests reproducibles con set de parametros documentado.
- [ ] Seleccion de parametros con justificacion tecnica minima.

### Fase D lista
- [ ] EA final corre en demo con monitoreo y limites activos.
- [ ] Procedimiento de rollback y pausa de estrategia documentado.
- [ ] Se cubren temas avanzados de Part 7 con al menos un lab ejecutado.

---

## 9) Riesgos y mitigacion

- Riesgo: sobreajuste por optimizacion agresiva.
  - Mitigacion: separar periodos in-sample/out-of-sample y validar en varios simbolos.
- Riesgo: ejecucion real distinta a backtest (slippage, spread variable).
  - Mitigacion: usar parametros conservadores y pruebas forward en demo.
- Riesgo: mala gestion emocional al pasar a real.
  - Mitigacion: checklist obligatoria de riesgo y fase demo minima por semanas.
- Riesgo: errores silenciosos por falta de logs.
  - Mitigacion: plantilla de logging y codigos de error estandar por modulo.

---

## 10) Verificacion y evidencia

- Verificacion minima por sesion: compilacion + prueba ejecutada en tester.
- Verificacion de cierre por fase: smoke de EA + reporte exportado.
- Verificacion final: demo integral con:
  - prueba de escenario normal;
  - prueba de escenario de error (sin datos/simbolo no valido);
  - validacion de bloqueo por limite de riesgo.
- Verificacion de alineacion con libro:
  - checklist de cobertura por Partes 1-7;
  - evidencia por sesion (captura/log/reporte) enlazada a su parte correspondiente.
- Verificacion de alineacion con manual:
  - para cada sesion con API nueva, registrar referencias consultadas del manual;
  - validar que el codigo use firmas/constantes correctas y manejo de errores asociado.
- Verificacion de include reference:
  - comprobar que el EA usa wrappers previstos (`Trade`, `Price`, `Timer`, etc.);
  - validar comportamiento de cada wrapper clave con prueba minima reproducible.
- Verificacion de complemento Mashnin:
  - validar indicador avanzado con objetos/eventos y limpieza correcta en `OnDeinit`;
  - validar reporte de eficiencia (drawdown, profit factor, estabilidad por periodo).
- Verificacion de track IA (si aplica):
  - validar ausencia de leakage en dataset y ventanas temporales;
  - validar inferencia reproducible (mismo modelo/version) y consumo correcto desde el flujo MQL5;
  - validar que EA+IA no degrade de forma critica control de riesgo ni estabilidad out-of-sample.

---

## 11) Extraccion y continuidad fuera de incubadora

1. Copiar `proyectos/curso_mql5/` al workspace de producto/curso.
2. Implementar materiales (codigo, datasets, grabaciones, evaluaciones) en ese workspace.
3. Mantener este plan como documento vivo en el repo del curso extraido.

---

## 12) Orden de implementacion recomendado

- [ ] Definir programa oficial de sesiones y rubrica de evaluacion.
- [ ] Crear plantillas base de EA e indicador.
- [ ] Construir y validar ejercicios de Fase A y B.
- [ ] Preparar datasets/periodos de prueba para Fase C.
- [ ] Integrar modulo de riesgo y hardening de Fase D.
- [ ] Preparar proyecto final y guia de entrega.
- [ ] Ejecutar revision cruzada (instructor alterno) en maquina limpia.
- [ ] Construir checklist de cobertura de libro (`mql5book.html`) y usarlo en cada cohorte.
- [ ] Construir hoja de referencia rapida (bloque -> secciones del manual -> funciones clave).
- [ ] Construir plantilla de arquitectura base de EA con includes `Mql5Book` para ruta A/B/C.
- [ ] Construir plantilla de indicador avanzado (OnCalculate + objetos + OnChartEvent) basada en Mashnin.
- [ ] Definir protocolo de optimizacion genetica y validacion walk-forward para cierre de cohortes.
- [ ] Definir plantilla de pipeline IA (dataset -> entrenamiento -> export -> inferencia -> filtro en EA).
- [ ] Definir criterio de activacion de track IA por ruta (obligatorio en C, optativo en A/B).

---

## 13) Checklist de completitud del plan

- [x] Objetivos y no-objetivos definidos.
- [x] Fases con entregables y DoD.
- [x] Contratos de entrada/salida del flujo didactico.
- [x] Criterios medibles de aceptacion.
- [x] Riesgos y mitigaciones principales.
- [x] Ruta de extraccion y continuidad.
- [ ] Definir broker demo de referencia y politica final de comisiones/slippage para pruebas estandar.
- [ ] Cerrar plantilla de trazabilidad formal Parte del libro -> sesion -> evidencia.
- [ ] Cerrar plantilla de trazabilidad manual -> API usada -> evidencia de validacion.
- [ ] Cerrar plantilla de trazabilidad include -> wrapper usado -> evidencia de comportamiento.
- [ ] Cerrar plantilla de trazabilidad Mashnin -> patron avanzado -> evidencia de ejecucion.
- [ ] Cerrar plantilla de trazabilidad IA -> modelo/version -> evidencia de comparativa con EA base.

**Ultima revision del documento:** 2026-04-25 — plan complementado con manual, include reference, Mashnin, track IA y plantilla minima de dataset para Lab G.
