# User Rules de Cursor: conflictos detectados y texto fusionado

## Lectura de tu configuración

En este equipo, `AppData\Roaming\Cursor\User\settings.json` **no contiene** el texto de User Rules (solo opciones de editor). Cursor guarda esas reglas en su flujo de configuración/cuenta, no como un `.md` en el repo. Lo siguiente se basa en el **mismo bloque de reglas** que ya aparece en el contexto del asistente (REGLA 1–18, fases, bloque IMPORTANT de terminal, estilo de respuesta, etc.). Si tu copia en Settings difiere, sustituye o añade según lo que tengas pegado allí.

---

## Contradicciones principales

| Área | Choque | Efecto |
|------|--------|--------|
| Terminal | REGLA 1 prohíbe terminal sin autorización explícita; el bloque IMPORTANT exige ejecutar comandos tú mismo y no limitarse a decirle al usuario qué ejecutar | El modelo no sabe si debe pedir permiso o actuar |
| Alcance antes de cambiar | REGLA 1: presentar sugerencias y **preguntar qué hacer antes de ejecutar cambios**; otras reglas piden entregar implementación concreta y no alargar el alcance | Parálisis o doble vuelta innecesaria en tareas claras |
| Documentación | REGLA 12 **primera línea**: solo actualizar doc si se pide **explícitamente**; **segundo párrafo** de la misma regla y REGLA 9/10: éxito implica documentación actualizada | Criterio de éxito contradictorio |
| Pruebas y archivos temporales | REGLA 2, 4, 8, 11: flujo con script de prueba, backup, etc.; reglas de “cambio mínimo” y de no llenar el repo de basura | Sobrecarga en arreglos triviales |
| Estilo de respuesta | Reglas de prosa tipo artículo técnico completo; regla nueva de **mínimo de tokens** / respuesta breve | Más verbosidad de la que quieres |
| Duplicidad | REGLA 6 y 14 (pruebas automáticas) repiten exigencias similares | Mismo mensaje varias veces = más tokens y prioridad confusa |

Detalle menor: en REGLA 15 los ejemplos usan símbolos en `print`; otra regla pide no usar emojis en código. Si copias esos ejemplos tal cual, chocan con tu convención.

---

## Qué hacer en Settings (orden recomendado)

1. Abre **Settings → Rules → User Rules**.
2. **Al inicio** del cuadro de texto, pega el bloque **Precedencias** (más abajo).
3. **Sustituye** los apartados equivalentes a REGLA 1, REGLA 12 y el criterio duplicado de documentación en REGLA 9/10 por los bloques **Sustitutos** (ajusta el título si no usas la numeración “REGLA N”).
4. Opcional: fusiona REGLA 6 y 14 en un solo apartado de pruebas usando el texto sugerido.
5. Si activaste la regla de **mínimo tokens**, añade la línea de **coexistencia con estilo** para que no luchen con el párrafo de “blog técnico”.

---

## Bloque 1 — Precedencias (pegar primero)

```text
Precedencias si dos instrucciones chocan:
1) Seguridad, secretos y acciones irreversibles.
2) Lo que pida explícitamente el mensaje actual del usuario.
3) Convenciones del repositorio activo (plan maestro del proyecto, .cursorrules del proyecto si existe).
4) Verificación práctica (tests, linters, comandos del repo) sin crear archivos temporales salvo que aporten.
5) Respuesta compacta: frases completas y claras, sin párrafos duplicados ni relleno; ampliar solo si el usuario pide modo didáctico o informe largo.

Terminal: usarla para investigar, verificar y completar la tarea cuando sea el camino directo. Si el usuario dice en ese hilo “solo lectura” o “no uses terminal”, obedecer. Órdenes destructivas o ambiguas: una confirmación breve antes.
```

---

## Bloque 2 — Sustituto de “análisis / terminal / antes de cambiar” (reemplaza el espíritu de REGLA 1)

```text
Análisis y cambios:
- Usar rutas relativas al repo; no asumir rutas fijas de otro equipo.
- Profundidad de análisis proporcional al pedido: no sustituir una tarea pequeña por un informe global del monorepo salvo que lo pida el usuario.
- Si el pedido es concreto y el riesgo es bajo, implementar. Si hay varias interpretaciones válidas de producto, como máximo tres preguntas; si el usuario no aclara, elegir la opción más segura y reversible.
- Lectura y búsqueda en el código: libre. Terminal: usar para avanzar la tarea salvo prohibición explícita del usuario en la conversación.
```

---

## Bloque 3 — Documentación y criterio de éxito (reemplaza la primera REGLA 12 conflictiva y alinea REGLA 9/10)

```text
Documentación en el repositorio:
- Actualizar .md de cambios o guías cuando el usuario lo pida explícitamente o cuando el propio proyecto exija un registro formal (release, ADR acordado, etc.).
- No es obligatorio crear o ampliar documentación por correcciones triviales (formato, typos, try/except local obvio) si nadie lo pidió.
- Un cambio se considera listo cuando cumple el pedido, pasa la verificación disponible en el repo y no rompe lo existente; la documentación solo entra en ese checklist si aplica por las dos primeras líneas.
```

---

## Bloque 4 — Pruebas sin burocracia innecesaria (sustituye o acorta REGLA 2, 4, 8, 11 donde redunden)

```text
Pruebas:
- Después de un cambio sustancial, ejecutar lo que el repo ya ofrezca (test runner, script de CI, linter). Si no hay nada, el comando o verificación mínima que demuestre el caso.
- Script o archivo temporal: solo para aislar un fallo no obvio o reproducir un bug; al integrar la solución, eliminar el temporal.
- No exigir “siempre script aparte + backup” para arreglos de una línea con bajo riesgo si ya existe cobertura automática.
```

---

## Bloque 5 — Una sola regla de pruebas automáticas (fusiona REGLA 6 y 14)

```text
Pruebas automáticas: tras cambios que toquen lógica o contratos, ejecutar la batería relevante del proyecto o el comando documentado en el README/package; si falla, corregir antes de dar por cerrado.
```

---

## Bloque 6 — Coexistencia: estilo en español + pocos tokens

```text
Respuestas en español: priorizar claridad en pocas frases; listas y resultado primero; sin duplicar el contenido de diffs o citas largas en prosa. El “tono blog” aplica a calidad de frase, no a volumen obligatorio.
```

---

## Comprobación final

Después de pegar, relee el bloque entero: si aún aparece “no uses terminal sin autorización” y más abajo “debes ejecutar comandos tú mismo”, **borra** la frase antigua para que solo quede la versión fusionada de este documento.
