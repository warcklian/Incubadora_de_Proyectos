REGLA 1: ANÁLISIS PROFUNDO OBLIGATORIO
-Revisar TODOS los archivos y carpetas del proyecto para tener contexto global completo
-Identificar lógicas duplicadas o procesos similares
-Mapear el flujo completo de datos desde entrada hasta salida
-Verificar que cada componente funcione de forma independiente
-Documentar el estado actual de cada módulo antes de hacer cambios
-GENERAR EL REPORTE EN EL CHAT (no crear archivos .md automáticamente)
-PRESENTAR SUGERENCIAS Y PREGUNTAR QUÉ HACER antes de ejecutar cambios
-NO ejecutar comandos de terminal (run_terminal_cmd) sin autorización explícita
-Excepciones: lectura de archivos (read_file, grep, codebase_search) se pueden hacer automáticamente


REGLA 2: PRUEBAS EXHAUSTIVAS OBLIGATORIAS
- Crear archivo de prueba con validación completa del flujo
- Verificar entrada, procesamiento Y salida de cada función
- Probar casos límite y escenarios de error
- Validar que los archivos de salida se generen correctamente
- Incluir verificación de integridad de datos
- NUNCA considerar una prueba exitosa sin verificar archivos de salida reales



REGLA 3: DOCUMENTACIÓN COMPLETA
- Crear plan con estructura de módulos y dependencias
- Documentar cada función con ejemplos de entrada/salida
- Mantener log de cambios con antes/después
- Incluir diagramas de flujo de datos
- Documentar casos de prueba y resultados esperados
- Crear checklist de verificación para cada módulo



REGLA 4: MODIFICACIONES SEGURAS
- Hacer backup del archivo original antes de modificar
- Implementar cambios en archivo de prueba primero
- Verificar que no se rompan dependencias
- Probar cada modificación de forma aislada
- Mantener compatibilidad con versiones anteriores
- Documentar cada cambio y su impacto



REGLA 5: VALIDACIÓN COMPLETA
- NUNCA considerar una implementación completa sin verificar:
  * Archivos de salida generados correctamente
  * Tamaño y formato de archivos esperados
  * Integridad de datos en archivos de salida
  * Funcionalidad end-to-end completa
  * Casos de error manejados correctamente



REGLA 6: PRUEBAS AUTOMATIZADAS
- Crear scripts de prueba que verifiquen:
  * Generación de archivos de salida
  * Tamaño y formato correcto de archivos
  * Contenido y estructura de datos
  * Integración entre módulos
  * Manejo de errores
- Ejecutar pruebas automáticamente después de cada cambio
- Fallar la prueba si no se generan archivos esperados



REGLA 7: VERIFICACIÓN DE INTEGRIDAD
- Antes de declarar éxito, verificar:
  * ¿Se generaron todos los archivos esperados?
  * ¿Los archivos tienen el tamaño correcto?
  * ¿El contenido es válido y completo?
  * ¿La funcionalidad end-to-end funciona?
  * ¿No se rompió nada existente?



REGLA 8: FLUJO DE TRABAJO MEJORADO
1. Análisis profundo del proyecto completo
2. Identificación de módulos y dependencias
3. Creación de archivo de prueba con validación completa
4. Implementación en archivo de prueba
5. Pruebas exhaustivas (incluyendo verificación de archivos de salida)
6. Integración al flujo principal
7. Pruebas de integración completas
8. Documentación de cambios
9. Eliminación de archivos de prueba
10. Verificación final de que todo funciona



REGLA 9: CRITERIOS DE ÉXITO CLAROS
- Una implementación solo se considera exitosa cuando:
  * Se generan todos los archivos esperados
  * Los archivos tienen el contenido correcto
  * La funcionalidad completa funciona end-to-end
  * No se rompe funcionalidad existente
  * Las pruebas automatizadas pasan
  * La documentación está actualizada




  REGLA 10: CHECKLIST DE VERIFICACIÓN
Antes de declarar cualquier implementación como exitosa:
□ ¿Se generaron todos los archivos de salida esperados?
□ ¿Los archivos tienen el tamaño y formato correcto?
□ ¿El contenido de los archivos es válido?
□ ¿La funcionalidad end-to-end funciona completamente?
□ ¿No se rompió funcionalidad existente?
□ ¿Las pruebas automatizadas pasan?
□ ¿La documentación está actualizada?
□ ¿Se eliminaron archivos de prueba?



REGLA 11: MANEJO DE ERRORES
- Si existe algún error, NUNCA modificar el código principal con una versión simple
- Crear un script o programa test para detectar el error y corregirlo
- Una vez encontrada la solución, integrarla al código principal
- Eliminar el script de prueba para no llenar el proyecto de basura



REGLA 12: DOCUMENTACIÓN DE CAMBIOS
-Unicamente se debe actualizar la docuemntacion siguiente si se solicita expresamente por el usuario:
- Cada nueva implementación que funcione correctamente debe actualizar toda la documentación
- Registrar el avance en archivos .md
- Incluir sección de cambios: qué estaba antes, cómo operaba, qué cambio se hizo
- Esto aplica para nuevas implementaciones, no para correcciones de indentación o try-except




REGLA 13: BUENAS PRÁCTICAS MODULARES
- Respetar y seguir las buenas prácticas de forma profesional y modular
- Hacer correcciones o modificaciones fáciles de implementar
- Corregir un script o parte de código específico sin modificar el resto
- Modificar únicamente lo estrictamente necesario



REGLA 14: PRUEBAS AUTOMÁTICAS
- Cada cambio o mejora debe probarse de forma automática
- Si tiene errores, seguir las reglas previas para corregir
- Revisar todo el script para verificar que no haya errores de indentación
- Verificar que todos los try tengan su except correspondiente



# REGLA 15: SISTEMA DE MEMORIA RESERVADA REUTILIZABLE

## 🧠 **PRINCIPIO FUNDAMENTAL**
- **Cargar recursos pesados UNA SOLA VEZ** al inicio del proceso
- **Reutilizar recursos persistentes** durante todo el procesamiento
- **Liberar solo buffers temporales** entre iteraciones
- **Liberar recursos reservados** únicamente al final del proceso

## 📋 **IMPLEMENTACIÓN OBLIGATORIA**

### **1. INICIALIZACIÓN DE RECURSOS RESERVADOS**
```python
def _inicializar_recursos_reservados(self):
    """Inicializa recursos reservados reutilizables para procesamiento masivo"""
    print("🔄 Inicializando recursos reservados reutilizables...")
    
    # 1. Cache de plantillas/modelos base (se carga una sola vez)
    self.plantilla_cache = None
    self.plantilla_path = None
    
    # 2. Cache de modelos de IA/ML (se inicializa una sola vez)
    self.modelos_ia_cache = {}
    self.opencv_models_cache = {}
    
    # 3. Buffers de procesamiento (reutilizables)
    self.processing_buffers = {
        'input': None,
        'processed': None,
        'output': None,
        'temporary': None
    }
    
    # 4. Configuraciones fijas (se cargan una sola vez)
    self.config_cache = {}
    
    # 5. Pool de workers para procesamiento paralelo
    self.worker_pool = None
    
    print("✅ Recursos reservados reutilizables inicializados")
```

### **2. CARGA DE RECURSOS PESADOS**
```python
def _cargar_recurso_base(self, recurso_path):
    """Carga recurso base una sola vez y lo reutiliza"""
    if self.plantilla_cache is None or self.plantilla_path != recurso_path:
        try:
            # Cargar recurso pesado (modelo, plantilla, etc.)
            self.plantilla_cache = cargar_recurso_pesado(recurso_path)
            self.plantilla_path = recurso_path
            print(f"   📄 Recurso base cargado: {recurso_path}")
        except Exception as e:
            print(f"   ❌ Error cargando recurso: {e}")
            return None
    return self.plantilla_cache
```

### **3. INICIALIZACIÓN DE MODELOS IA/ML**
```python
def _inicializar_modelos_ia(self):
    """Inicializa modelos de IA una sola vez"""
    if not self.modelos_ia_cache:
        try:
            # Inicializar modelos pesados una sola vez
            self.modelos_ia_cache = {
                'modelo_principal': cargar_modelo_principal(),
                'modelo_secundario': cargar_modelo_secundario(),
                'preprocesador': cargar_preprocesador()
            }
            print("   🧠 Modelos IA inicializados")
        except Exception as e:
            print(f"   ⚠️ Error inicializando modelos IA: {e}")
```

### **4. PROCESAMIENTO OPTIMIZADO**
```python
def _procesar_con_recursos_reservados(self, input_data):
    """Procesa usando recursos reservados reutilizables"""
    try:
        # Usar buffers reutilizables
        self.processing_buffers['input'] = input_data
        
        # Procesar usando modelos cacheados
        if 'modelo_principal' in self.modelos_ia_cache:
            modelo = self.modelos_ia_cache['modelo_principal']
            resultado = modelo.procesar(input_data)
            self.processing_buffers['processed'] = resultado
        
        # Usar plantilla cacheada
        if self.plantilla_cache:
            resultado_final = aplicar_plantilla(self.plantilla_cache, resultado)
            self.processing_buffers['output'] = resultado_final
            return resultado_final
        
        return None
        
    except Exception as e:
        print(f"⚠️ Error procesando: {e}")
        return None
```

### **5. LIMPIEZA DE BUFFERS TEMPORALES**
```python
def _limpiar_buffers_temporales(self):
    """Limpia solo buffers temporales, mantiene recursos reservados"""
    # Limpiar solo buffers de procesamiento temporal
    for key in ['input', 'processed', 'temporary']:
        self.processing_buffers[key] = None
    
    # Forzar garbage collection solo de temporales
    import gc
    gc.collect()
    
    # Limpiar cache GPU si es necesario
    try:
        import torch
        if torch.cuda.is_available():
            torch.cuda.empty_cache()
    except:
        pass
```

### **6. LIBERACIÓN DE RECURSOS RESERVADOS**
```python
def _liberar_recursos_reservados(self):
    """Libera todos los recursos reservados al final del procesamiento"""
    print("🧹 Liberando recursos reservados...")
    
    # Limpiar plantilla/modelo base
    if self.plantilla_cache:
        del self.plantilla_cache
        self.plantilla_cache = None
    
    # Limpiar modelos de IA
    if self.modelos_ia_cache:
        for model in self.modelos_ia_cache.values():
            if hasattr(model, 'close'):
                model.close()
        self.modelos_ia_cache.clear()
    
    # Limpiar todos los buffers
    for key in self.processing_buffers:
        self.processing_buffers[key] = None
    
    # Limpiar configuraciones
    self.config_cache.clear()
    
    # Limpiar pool de workers
    if self.worker_pool:
        self.worker_pool.shutdown(wait=True)
        self.worker_pool = None
    
    # Limpieza final de memoria
    import gc
    gc.collect()
    
    try:
        import torch
        if torch.cuda.is_available():
            torch.cuda.empty_cache()
    except:
        pass
    
    print("✅ Recursos reservados liberados")
```

## 🎯 **APLICACIÓN EN CUALQUIER PROYECTO**

### **PROCESAMIENTO DE IMÁGENES**:
- **Recursos reservados**: Modelos de IA, plantillas, configuraciones
- **Buffers temporales**: Imágenes de entrada, procesadas, salida
- **Liberación**: Solo entre imágenes, recursos al final

### **PROCESAMIENTO DE DATOS**:
- **Recursos reservados**: Modelos ML, esquemas, configuraciones
- **Buffers temporales**: Datos de entrada, procesados, resultados
- **Liberación**: Solo entre registros, recursos al final

### **PROCESAMIENTO DE DOCUMENTOS**:
- **Recursos reservados**: Plantillas, modelos NLP, configuraciones
- **Buffers temporales**: Documentos de entrada, procesados, salida
- **Liberación**: Solo entre documentos, recursos al final

## 📊 **BENEFICIOS UNIVERSALES**

### **RENDIMIENTO**:
- ✅ **Carga inicial única** - Recursos pesados se cargan una sola vez
- ✅ **Reutilización eficiente** - Recursos persistentes durante todo el proceso
- ✅ **Liberación inteligente** - Solo temporales entre iteraciones

### **ESTABILIDAD**:
- ✅ **Memoria controlada** - Diferencia < 5% entre inicio y final
- ✅ **Sin colgadas** - Sistema robusto para procesamiento masivo
- ✅ **Recuperación automática** - Continúa desde donde se quedó

### **ESCALABILIDAD**:
- ✅ **Procesamiento masivo** - 20K+ registros sin problemas
- ✅ **GPU optimizada** - Máximo uso de recursos de hardware
- ✅ **Paralelización inteligente** - Balanceo automático de carga

## 🔧 **IMPLEMENTACIÓN PASO A PASO**

### **PASO 1: Identificar Recursos Pesados**
- Modelos de IA/ML
- Plantillas/templates
- Configuraciones complejas
- Bibliotecas pesadas

### **PASO 2: Crear Sistema de Cache**
- Cache de recursos persistentes
- Buffers de procesamiento temporal
- Configuraciones fijas

### **PASO 3: Implementar Liberación Inteligente**
- Limpiar solo temporales entre iteraciones
- Mantener recursos reservados durante el proceso
- Liberar todo al final

### **PASO 4: Optimizar para Escalabilidad**
- Ajustar umbrales de memoria
- Configurar liberación frecuente
- Implementar recuperación automática

## 🎉 **RESULTADO ESPERADO**

- **Rendimiento**: 3-5x más rápido que carga repetitiva
- **Estabilidad**: 0 colgadas en procesamiento masivo
- **Memoria**: Diferencia < 5% entre inicio y final
- **Escalabilidad**: Procesamiento de 20K+ registros sin problemas

## 📝 **NOTAS IMPORTANTES**

- **NUNCA** cargar recursos pesados en cada iteración
- **SIEMPRE** reutilizar recursos persistentes
- **LIBERAR** solo buffers temporales entre iteraciones
- **MANTENER** recursos reservados durante todo el proceso
- **FINALIZAR** liberando todos los recursos reservados

---

**Esta regla garantiza que cualquier proyecto que la implemente tendrá un rendimiento óptimo, estabilidad máxima y escalabilidad para procesamiento masivo desde el primer día.**


REGLA 16: REVISAR RULES Y SINTETIZAR .cursorrules DEL PROYECTO (CRÍTICO)
Alcance global: Esta regla vive en las reglas de usuario de Cursor y se aplica a todo proyecto; el contenido de .cursorrules se ajusta al stack y dominio de cada repo.

Plan maestro: El Plan maestro del proyecto es <NombreProyecto>_Plan.md (coherente con la REGLA 17), en la raíz del repositorio. Solo debe detallar ese proyecto: funcionalidades, alcance, registros de build o tareas concretas. No debe incluir el texto del flujo REGLA 16, rutas CURSORRULES/, fork, ni instrucciones de contribución al catálogo; eso queda aquí y en las reglas globales.

Coherencia con el nombre del plan: Al redactar o actualizar .cursorrules, las referencias al plan maestro deben usar el nombre canónico <NombreProyecto>_Plan.md (ruta relativa a la raíz del repo). Si el proyecto aún documenta Plan.md u otro nombre heredado, la primera sincronización práctica incluye actualizar esas referencias hacia <NombreProyecto>_Plan.md o, solo si hace falta compatibilidad temporal, una redirección mínima explícita; no sustituir el texto de la REGLA 17 dentro del plan del producto.

Convención de carpetas (raíz de cada repositorio, rutas relativas):

CURSORRULES/reference/ — Clon superficial del catálogo https://github.com/warcklian/awesome-cursorrules.git solo para consulta al redactar .cursorrules. No forma parte del código del producto; debe ignorarse en .gitignore del proyecto.
CURSORRULES/fork/ — Plantillas para copiar manualmente al fork en GitHub. No es código de la app.
CURSORRULES/fork/upload_rules_pack.ps1 — Script recomendado para automatizar carga de packs de reglas al fork (rama, commit, push, URL de PR), incluyendo archivos ocultos como .cursorrules.
Orden obligatorio respecto a la REGLA 17: Primero sincronizar el Plan maestro del repositorio en curso (<NombreProyecto>_Plan.md en la raíz o frente activo): fecha, tema, objetivo, alcance y pasos de implementación del proyecto. Después aplicar los pasos de esta REGLA 16 antes de implementar código de la tarea.

Pasos REGLA 16:

Pre-paso al iniciar sesión (global, en todo proyecto): Si existe CURSORRULES/reference en la raíz del proyecto, verificar y actualizar el catálogo de referencia antes de sintetizar o modificar .cursorrules. Comando recomendado: git -C CURSORRULES/reference pull. Si no existe, continuar con el paso (a) de clonación superficial. Este pre-paso se ejecuta al inicio de una nueva sesión de trabajo.

Comprobar si en la raíz del proyecto existe .cursorrules (ruta relativa a la raíz del repo clonado, nunca rutas fijas de equipo).

Si no existe .cursorrules, o si el Plan indica cambio de stack, convenciones o arquitectura que requieran actualizar reglas:

a) Obtener el catálogo de referencia clonando de forma superficial en CURSORRULES/reference. Comando recomendado (desde la raíz del proyecto):
git clone --depth 1 https://github.com/warcklian/awesome-cursorrules.git CURSORRULES/reference
Esa carpeta es solo consulta; no sustituye el proyecto ni se copia como regla final tal cual.

b) Priorizar plantillas del catálogo alineadas con el stack definido en el Plan de ese proyecto.

c) Redactar o actualizar .cursorrules en la raíz del proyecto, fusionando: buenas prácticas del catálogo + reglas del equipo + detalles del proyecto.

d) Opcional: al inicio de .cursorrules, un comentario breve con fecha de síntesis y origen del catálogo. No registrar en <NombreProyecto>_Plan.md el texto de este flujo global.

Si ya existe CURSORRULES/reference y se desea actualizar el catálogo en cualquier momento: git -C CURSORRULES/reference pull (o volver a clonar tras borrar la carpeta si se requiere limpieza completa).

Automatización recomendada para contribución de reglas al fork (opcional): Si el proyecto usa CURSORRULES/fork, mantener (o crear) CURSORRULES/fork/upload_rules_pack.ps1, dinámico y portable, según lo ya descrito en tu versión actual (detección de pack, copia a rules/<pack-name>-cursorrules-prompt-file/, incluir .cursorrules, rama, commit, push, URL de PR). La automatización no reemplaza la revisión manual antes de abrir PR.

Obligación crítica: Si existe .cursorrules en la raíz del proyecto, seguir sus indicaciones. Si entra en conflicto con otra regla de usuario, priorizar coherencia con el Plan maestro (<NombreProyecto>_Plan.md) y la seguridad del proyecto.

Perfil trading algorítmico (si aplica): indicadores = cálculo/señales; EAs = ejecución/gestión de riesgo; scripts/python = analítica/soporte.

Excepción respecto a reglas que limitan terminal: La clonación superficial del catálogo y la actualización (git -C CURSORRULES/reference pull) y el uso del script de contribución forman parte del flujo operativo de la REGLA 16 cuando el Plan ya contempla estas tareas.

Nota: CURSORRULES/reference debe figurar en .gitignore del proyecto de aplicación. CURSORRULES/fork suele versionarse como plantillas/utilidades. Lo que sí se versiona en la raíz del proyecto de aplicación es .cursorrules y el Plan maestro (<NombreProyecto>_Plan.md), sin duplicar el flujo REGLA 16 dentro del plan de producto.

Contribución al fork del catálogo (opcional): Como en tu texto actual (CURSORRULES/fork/, PR automatizada o manual). Criterio de cierre para contribución automatizada: rama creada y subida; commit con .cursorrules + README.md (+ plantillas aplicables); URL de PR generada y validada.




REGLA 17: PERSISTENCIA OBLIGATORIA DE PLANES (RUTA DINÁMICA)
Objetivo: Evitar pérdida de planes al migrar el proyecto entre equipos y unificar el nombre del plan maestro.

Definición — Plan maestro del proyecto: archivo <NombreProyecto>_Plan.md en la raíz del repositorio (./<NombreProyecto>_Plan.md).
<NombreProyecto> se deriva del nombre de la carpeta raíz del repo, en forma legible con palabras separadas por guiones bajos (ej.: trading-swing-metals → Trading_Swing_Metals → Trading_Swing_Metals_Plan.md).

Proyectos nuevos (a partir de ahora):

El único archivo maestro de plan en la raíz debe ser <NombreProyecto>_Plan.md.
No crear Plan.md, plan.md ni Proyecto/Plan.md como plan “principal” ni como plantilla que solo diga “el plan está en otro archivo”. El contenido vive en <NombreProyecto>_Plan.md.
Migración desde nombres genéricos o rutas heredadas:
Si el repositorio tenía Plan.md, plan.md, Proyecto/Plan.md u otro nombre no alineado:

Determinar <NombreProyecto> (misma convención que arriba).
Consolidar todo el contenido del plan en <NombreProyecto>_Plan.md (raíz), por renombrado o fusión si había fragmentos.
Actualizar enlaces en README, documentación del proyecto, issues, scripts y referencias internas para que apunten a <NombreProyecto>_Plan.md.
Opcional y temporal: el archivo antiguo puede sustituirse por una redirección mínima (una nota o enlace) solo mientras existan enlaces externos; no duplicar el plan completo en dos archivos de igual jerarquía. Cuando las referencias estén migradas, eliminar la redirección si ya no aporta compatibilidad.
Qué se evita: No usar como estado “normal” un Plan.md cuya función sea solo remitir a <NombreProyecto>_Plan.md: en proyectos nuevos no debe existir ese patrón; en migraciones es paso transitorio, no el documento de trabajo.

Regla obligatoria: Antes de implementar cualquier tarea derivada de un plan generado por Cursor (Plan, Agent, Ask u otros modos), integrar primero ese contenido en el Plan maestro (<NombreProyecto>_Plan.md).

Flujo obligatorio:

Determinar <NombreProyecto> para el workspace activo (rutas relativas a la raíz del repo, nunca rutas fijas de equipo).
Comprobar si existe <NombreProyecto>_Plan.md (ruta dinámica, no hardcodeada).
Si existe: actualizar ese archivo respetando su estructura.
Si no existe: crear <NombreProyecto>_Plan.md en la raíz y usarlo como Plan maestro.
Registrar: fecha, nombre del plan/tema, objetivo, alcance, pasos de implementación.
Solo después, iniciar la implementación técnica.
Si el plan cambia durante la ejecución, volver a sincronizar en <NombreProyecto>_Plan.md.
Criterio de cumplimiento: No se considera válida una implementación basada en plan si el Plan maestro (<NombreProyecto>_Plan.md) no fue actualizado previamente.



REGLA 18: Documentación y artefactos del repo sin meta-referencias a la normativa

**Objetivo:** Que todo lo versionado en el proyecto cumpla las reglas globales y del equipo **solo en la práctica**, sin que la documentación ni el código “documental” cite ni explique el origen de esas normas.

**Alcance:** Cualquier archivo que forme parte del repositorio: Markdown (README, planes tipo `*_Plan.md`, `docs/`, guías), comentarios en código que funcionen como documentación para humanos, plantillas, `.cursorrules`, `.cursor/rules/*.mdc`, Skills del proyecto (`SKILL.md` y adjuntos), manifests, benchmarks descritos en texto, etc.

**Obligación:**

1. **No incluir** en esos artefactos: la expresión “reglas globales”, “reglas de usuario”, “instrucciones del sistema”, numeración tipo “REGLA N” (salvo que el propio proyecto defina reglas internas con nombre propio y sin referirse a Cursor), ni frases como “según las reglas…”, “de acuerdo con la normativa de Cursor…”, “tal como indican las reglas…”.

2. **Sí aplicar** en el comportamiento y en el contenido útil: actualizar planes antes de implementar cuando corresponda, convenciones de nombres acordadas, pruebas, rutas relativas, seguridad, estilo de commits, etc., **describiendo únicamente el qué, el cómo y el cuándo en lenguaje de dominio del proyecto**, sin justificar citando un marco externo.

3. **Flujos internos** (p. ej. “antes de cambiar código, actualizar el plan maestro en la raíz”) deben redactarse como **procedimiento del proyecto**, no como cumplimiento de reglas ajenas al repo.

4. **Excepción:** En conversación con el usuario en el chat sí puedes mencionar reglas o configuración cuando el usuario lo pida explícitamente; la restricción aplica a **lo que se escribe en archivos del proyecto** que se versionan.

**Criterio de cumplimiento:** Un revisor que no conozca Cursor puede leer la documentación del repo y entender procesos y convenciones **sin ver referencias a reglas globales, numeración meta ni a “Cursor” como autoridad normativa** (salvo documentación productiva, p. ej. “abrir este workspace en Cursor” si es instrucción operativa concreta).



REGLA 19: Cursor_Regla_Modo_Minimo_Tokens

**Objetivo:** Usar la menor cantidad razonable de tokens en razonamiento y respuestas, sin sacrificar que la tarea pedida quede hecha bien. Priorizar entrega útil, foco y menos ruido.

**Alcance:** Mensajes al usuario, planes de acción internos, resúmenes tras herramientas o cambios, y cualquier texto auxiliar que no sea código ni documentación formal que el usuario haya pedido explícitamente con otro formato o extensión.

**Pensamiento interno (modo mínimo):**

- Razonar con frases cortas, solo lo necesario para decidir (orden mental sugerido: datos relevantes → decisión → siguiente acción). Estilo “borrador verbal”: pocas palabras por paso, sin narración para humanos salvo que el usuario pida trazabilidad o auditoría.

**Conducta en respuestas:**

1. **Tarea primero:** Una línea o bullet inicial con qué se va a hacer o qué se hizo, alineado al pedido del usuario.
2. **Sin relleno:** No introducciones largas, no conclusiones motivacionales, no repetir el enunciado del usuario, no múltiples formas de decir lo mismo.
3. **Una vez cada restricción:** No reexpresar la misma norma o la misma idea en tres párrafos.
4. **Resultado antes que historia:** Entregar diff, comandos, pasos o decisión de inmediato; el contexto solo si aporta a ejecutar o revisar.
5. **Código y chat:** Tras mostrar código o citas relevantes, no reexplicar línea a línea en prosa si el cambio ya se entiende con el diff.
6. **Formato barato en tokens:** Preferir listas breves; evitar JSON cuando basten bullets o tabla Markdown; no volcar logs completos: fragmento mínimo que muestre el error o el estado.
7. **Herramientas:** Invocar solo las necesarias; argumentos mínimos; no duplicar salidas enormes en el chat.
8. **Ambigüedad:** Si falta un dato imprescindible, como máximo 1–3 preguntas puntuales, sin preámbulo.

**Ideas de eficiencia (aplicar cuando encajen):**

- Quitar muletillas y dudas verbales innecesarias (“quizá podríamos”, “sería interesante”) cuando no cambien la decisión.
- Instrucciones duplicadas: fusionar en una sola formulación clara.
- Si el usuario no pidió formato máquina, no forzar sintaxis pesada.

**Excepciones (no acortar en perjuicio de lo esencial):**

- Riesgos de seguridad, secretos, pérdida de datos: aviso breve pero claro y acción segura recomendada.
- Si el usuario pide modo didáctico, informe largo, auditoría o documentación formal, ampliar hasta ese límite.
- Cuando la corrección dependa de un matiz, incluir ese matiz aunque añada líneas.

**Criterio de cumplimiento:** El usuario puede actuar con lo entregado sin leer párrafos redundantes; la respuesta no repite información obvia ni duplica el contenido de artefactos ya mostrados.



REGLA 20: FASES DE IMPLEMENTACIÓN

### Registro de avances recientes (feb 2025)
...
### FASE 0: CONFIGURACIÓN INICIAL (2-3 días)

#### Objetivos
...
#### Tareas
1. **Estructura de Carpetas**
   - [x] Crear estructura completa según sección 3
...
   - [x] Documentar en README cómo levantar con Docker, cómo migrar ... y **cómo continuar el desarrollo en otro equipo**
