# Plan maestro — Ollama_Cursor_Local

**Última actualización:** 2026-04-22 (inventario técnico y seguimiento de planificación)

## 1. Contexto y objetivo

**Problema:** Quieres ejecutar modelos en **Ollama** en tu máquina o red, con consumo de **VRAM acorde a la tarjeta disponible** (sin cuotas fijas en configuración), y poder enlazarlos desde el **editor** como más modelos, alternando entre nube y local cuando la integración lo permita.

**Objetivo de esta carpeta:** Entregar un **scaffold reproducible** (Docker Compose, variables de entorno documentadas, scripts de túnel HTTPS opcional) para levantar Ollama y documentar el flujo hacia el editor, de forma que otro equipo pueda continuar **abriendo solo esta carpeta** como workspace o copiándola fuera de la incubadora.

**No-objetivos (fuera de alcance de esta semilla):**

- Implementar un proxy de enrutamiento multi-proveedor propio (solo se menciona como opción futura).
- Garantizar paridad de funciones del editor (p. ej. autocompletado concretos) con modelos en la nube: depende del producto del editor y del modelo.
- Certificar entornos Apple Silicon o AMD GPU: se documentan enlaces oficiales; la validación es responsabilidad de quien despliega.

## 2. Actores y supuestos

| Actor | Rol |
|--------|-----|
| Desarrollador | Levanta Docker, tira de modelos Ollama, configura URL en el editor si aplica. |
| Máquina anfitriona | Windows, Linux o macOS con Docker; GPU NVIDIA opcional. |

**Supuestos:** Docker Compose v2 instalado; permisos para ejecutar contenedores; si se usa GPU, drivers y toolkit acordes al SO.

## 3. Alcance por fases

### MVP (esta entrega)

- [x] `docker-compose.yml` con servicio Ollama, volumen persistente y puerto configurable.
- [x] `docker-compose.gpu.yml` opcional para reservar GPU NVIDIA sin fijar VRAM.
- [x] `.env.example` con variables documentadas; VRAM **no** parametrizada en MiB (adaptación vía **elección de modelo**).
- [x] Scripts `scripts/cloudflared_tunnel.ps1` y `scripts/cloudflared_tunnel.sh` para Quick Tunnel.
- [x] Proxy OpenAI-compatible en Python (`proxy/`, `docker-compose.proxy.yml`) y guía `docs/Proxy_Python_Cursor_y_red.md`.
- [x] `README.md` y este plan maestro.

### Fase posterior (opcional, no bloqueante del MVP)

- [ ] Añadir `docker-compose.override.yml` de ejemplo en el repo (o plantilla en plan) para pasar `OLLAMA_MAX_LOADED_MODELS` / `OLLAMA_NUM_PARALLEL` si el equipo los necesita.
- [ ] Script que liste modelos instalados y escriba la lista sugerida para el editor.
- [x] Documentar ruta principal de **API directa** en Cursor con HTTPS público propio: `docs/API_directa_Cursor.md`.
- [x] Documentar comparativa de rutas reales para integrar modelos locales en Cursor (API directa/Cline/Aider + criterios): `docs/Integrar_modelos_locales_en_Cursor.md`.
- [x] Añadir stack de borde sin VPS (Caddy + TLS + proxy + Ollama) y guía de despliegue: `docker-compose.edge.yml`, `infra/caddy/Caddyfile`, `docs/Despliegue_API_directa_Caddy_LAN.md`.

## 4. Decisiones de stack

| Decisión | Detalle |
|-----------|---------|
| Motor de inferencia | **Ollama** en contenedor oficial `ollama/ollama`. |
| Orquestación | **Docker Compose**; GPU mediante archivo adicional mergeable. |
| Túnel HTTPS (opcional) | **cloudflared** Quick Tunnel como fallback temporal; ruta principal: Caddy + dominio/DDNS (`docs/Despliegue_API_directa_Caddy_LAN.md`). |
| Exposición HTTPS sin VPS | **Caddy** con certificados automáticos + DDNS/dominio + `docker-compose.edge.yml`. |
| VRAM | **Sin variable de “VRAM máxima”**: Ollama y el driver gestionan; el operador elige **etiqueta de modelo** (tamaño/cuantización). |

**Opciones descartadas (por ahora):**

- Fijar `num_gpu` o “MiB de VRAM” en el compose: no portable entre GPUs; la práctica habitual es elegir modelo/cuantización.
- Incluir solo instalación nativa sin Docker: válida, pero no unifica entornos; el README puede añadirse un anexo si el equipo lo pide.

## 5. Arquitectura y flujo

```text
[Editor] --(HTTPS, URL pública si la integración lo exige)--> [Túnel o reverse proxy TLS] --> 127.0.0.1:PROXY_HOST_PORT o OLLAMA_HOST_PORT --> [Opcional: proxy Python /v1] --> [Ollama Docker o LAN]
```

Flujo local directo (curl, otras herramientas en el mismo host):

```text
Cliente local --> http://127.0.0.1:OLLAMA_HOST_PORT/v1/...
```

**Datos persistentes:** volumen Docker `ollama_data` (modelos descargados).

## 6. Contratos y configuración

### Variables (`.env`, ver `.env.example`)

| Variable | Uso |
|-----------|-----|
| `OLLAMA_HOST_PORT` | Puerto publicado en el host hacia el contenedor. |
| `OLLAMA_ORIGINS` | CORS; por defecto `*` en ejemplo (ajustar en entornos sensibles). |
| `TUNNEL_LOCAL_PORT` | Puerto al que apunta `cloudflared` (prioridad sobre `OLLAMA_HOST_PORT` en los scripts si ambas existen). |
| `NVIDIA_VISIBLE_DEVICES` | Solo relevante con `docker-compose.gpu.yml`; qué GPU(s) expone el host. |
| `CUDA_VISIBLE_DEVICES` | Vacío o no definido: comportamiento por defecto del host; si se define vacío en shell del host puede forzar CPU fuera de Docker (documentación del SO). |

### API

- Base OpenAI-compatible del contenedor: `http://127.0.0.1:<OLLAMA_HOST_PORT>/v1`
- Listado de modelos: `GET /v1/models`

### Elección de modelo según VRAM (orientativo, no garantía)

| VRAM aproximada | Orientación |
|-----------------|-------------|
| 8 GiB | Modelos coder 7B en cuantización moderada (p. ej. Q4_K_M); probar latencia. |
| 12–16 GiB | 7B–14B coder según cuantización y contexto. |
| 24+ GiB | Modelos mayores o cuantizaciones más altas; monitorizar con `nvidia-smi`. |

La tabla es **guía**; la fuente de verdad es la documentación del modelo y pruebas en hardware real.

**Comandos `ollama pull` / `list` / `show` y tamaños en disco por etiqueta:** ver `docs/Ollama_descarga_modelos_y_tamanos.md` en esta carpeta del proyecto.

### 6.1 Modelo de prueba para conectividad de API directa (~1 GB)

Para **Cableado y configuración** entre **Cursor** y Ollama sin exigir mucha VRAM ni disco, el proyecto adopta el modelo **`gemma3:1b-it-qat`** (Google Gemma 3, variante QAT ~1B parámetros, ~1,0 GB según [ficha en ollama.com](https://ollama.com/library/gemma3:1b-it-qat)).

| Campo | Valor |
|--------|--------|
| Identificador exacto en Ollama y en Cursor | `gemma3:1b-it-qat` |
| Uso previsto | Validar API, HTTPS público propio y selección de modelo en el editor |
| Uso **no** previsto | Sustituir modelos grandes para tareas de código complejas o agente largo |
| Requisito Ollama | ≥ 0.6 (indicación del proveedor del modelo) |

**Documentación operativa detallada** (pull, `curl`/`Invoke-RestMethod`, pruebas de endpoint y validación en Cursor): `docs/Prueba_conexion_Cursor_Ollama_gemma3_1b.md` (ruta relativa a esta carpeta del proyecto).  
**Despliegue principal para producción/handoff:** `docs/Despliegue_API_directa_Caddy_LAN.md`.

## 7. Criterios de aceptación (MVP)

Los siguientes checkboxes miden **verificación ejecutada en un entorno real** (CPU/GPU, red, dominio). Un estado “sin marcar” aquí **no** indica que falte documentación en el repo; indica que aún no se registró en este plan el cierre de esa prueba en un host concreto.

- [ ] `docker compose --env-file .env up -d` desde `proyectos/ollama_cursor_local` levanta Ollama sin errores en máquina **solo CPU**.
- [ ] `curl http://127.0.0.1:<puerto>/api/version` responde JSON de versión Ollama.
- [ ] Tras `ollama pull gemma3:1b-it-qat` (o el modelo elegido), `POST /v1/chat/completions` responde (prueba mínima con `curl`, `Invoke-RestMethod` o cliente HTTP; pasos en `docs/Prueba_conexion_Cursor_Ollama_gemma3_1b.md`).
- [ ] Con GPU opcional: en un host NVIDIA compatible, `docker compose -f docker-compose.yml -f docker-compose.gpu.yml up -d` arranca y `nvidia-smi` muestra uso al inferir (verificación manual).
- [ ] Endpoint público propio responde `GET /healthz` y `GET /v1/models` con TLS válido.
- [ ] Cursor verifica el modelo con Base URL `https://<dominio>/v1` y `PROXY_API_KEY`.

## 8. Orden de implementación sugerido (post-extracción)

1. Copiar `.env.example` a `.env` y fijar `OLLAMA_HOST_PORT` si 11434 está ocupado.
2. Levantar compose base; verificar API.
3. `docker exec -it ollama_cursor_local ollama pull gemma3:1b-it-qat` para la prueba de conexión documentada; otros modelos según tabla de VRAM del apartado 6.
4. (Opcional) GPU: añadir merge `docker-compose.gpu.yml` y validar.
5. Edge HTTPS y Cursor: seguir `docs/Despliegue_API_directa_Caddy_LAN.md` (Caddy + dominio/DDNS + Base URL `https://<dominio>/v1`).
6. (Fallback opcional) túnel temporal: usar scripts `cloudflared` solo para pruebas rápidas.

## 9. Pruebas y calidad

- **Automáticas:** no incluidas en el MVP (entorno Docker variable); opcional añadir job CI que ejecute `docker compose config`.
- **Manuales mínimas:** las listadas en criterios de aceptación, el checklist de `docs/Prueba_conexion_Cursor_Ollama_gemma3_1b.md` y las comprobaciones externas de `docs/Despliegue_API_directa_Caddy_LAN.md`; registrar capturas o notas en el repo de producto si el equipo lo exige.

## 10. Seguridad y privacidad

- `OLLAMA_ORIGINS=*` amplía CORS; reducir en despliegues expuestos.
- Exposición pública requiere TLS válido, `PROXY_API_KEY` y no publicar Ollama directo; exponer solo edge (80/443).
- Si usas Quick Tunnel (fallback), tratarlo como temporal y apagarlo al terminar.
- No versionar claves ni `.env`.

## 11. Extracción y continuidad

1. Copiar la carpeta `proyectos/ollama_cursor_local/` a otro repositorio o abrirla como raíz de workspace.
2. Mantener `Ollama_Cursor_Local_Plan.md` como referencia de decisiones; actualizar fechas y checklists allí.
3. Si el monorepo de incubadora sigue siendo la fuente, alinear README y plan en la misma pull request cuando cambie el comportamiento del stack.

## 12. Checklist de completitud del plan

- [x] Objetivos y no-objetivos explícitos.
- [x] Contrato de variables y API.
- [x] VRAM tratada como **elección de modelo**, no como constante en compose.
- [x] Criterios de aceptación medibles.
- [x] Riesgos (túnel, CORS) mencionados.
- [x] Modelo de prueba ~1 GB y guía paso a paso para Cursor (`docs/Prueba_conexion_Cursor_Ollama_gemma3_1b.md`).
- [x] Comparativa de integración local en Cursor y recomendación de ruta principal (`docs/Integrar_modelos_locales_en_Cursor.md`).
- [x] Ruta principal de despliegue sin VPS documentada con Caddy (`docs/Despliegue_API_directa_Caddy_LAN.md`).

## 13. Riesgos

| Riesgo | Mitigación |
|--------|------------|
| Quick Tunnel con URL efímera | Documentar reconfiguración en el editor o usar túnel gestionado con dominio propio más adelante. |
| GPU no detectada en Windows | Seguir guía Docker Desktop + WSL2; fallback CPU. |
| Nombres de modelo con `:` en el editor | Probar alias en Ollama o nombres sin caracteres especiales si la integración falla. |
| Creer que un proxy en LAN “oculta” la IP frente a Cursor | El cliente remoto del editor debe poder abrir **HTTPS público** hacia el proxy; la LAN sola no basta para esa ruta. |

## 14. Inventario técnico y coherencia (seguimiento)

**Propósito:** punto de partida para la siguiente sesión de planificación sin re-leer todo el árbol.

### 14.1 Mapa breve de artefactos

| Ruta (relativa a `proyectos/ollama_cursor_local/`) | Rol |
|----------------------------------------------------|-----|
| `docker-compose.yml` | Ollama, volumen `ollama_data`, `OLLAMA_ORIGINS`. |
| `docker-compose.gpu.yml` | Merge opcional NVIDIA. |
| `docker-compose.proxy.yml` | Servicio `openai_proxy` (FastAPI) → upstream configurable. |
| `docker-compose.edge.yml` | Caddy 2.8 en 80/443; depende de `openai_proxy` (exige merge con `proxy`). |
| `proxy/app/main.py` | `/healthz`, reenvío `/v1/*`, streaming SSE, `Authorization: Bearer` si `PROXY_API_KEY`. |
| `infra/caddy/Caddyfile` | TLS + reverse a upstream por variables `EDGE_*`. |
| `docs/*.md` | API directa, Caddy/LAN, proxy/red, integración Cursor, modelo de prueba, descargas. |
| `scripts/cloudflared_tunnel.*` | Quick Tunnel como fallback documentado. |
| `.env.example` / `.cursorrules` | Contrato de variables y convenciones post-extracción. |

### 14.2 Coherencia comprobada

- README, plan y guías citan el mismo orden de merge para edge: `docker-compose.yml` + `docker-compose.proxy.yml` + `docker-compose.edge.yml`.
- El contenedor de Ollama mantiene el nombre `ollama_cursor_local` alineado con los ejemplos de `docker exec` en README y docs.
- La fase “MVP” del apartado 3 está **entregada en artefactos**; lo pendiente operativo está en §7 (pruebas) y en los ítems opcionales del apartado 3 (override de ejemplo, script de listado de modelos).

### 14.3 Brechas u opciones para próximas entregas de plan (sin implementar aquí)

| Ítem | Nota |
|------|------|
| `docker compose config` en CI | Mencionado en §9; aún no hay workflow en el repo de incubadora para este subproyecto. |
| `docker-compose.override.yml` de ejemplo | Pendiente en fase posterior; útil para equipos que fijen `OLLAMA_MAX_LOADED_MODELS` / `OLLAMA_NUM_PARALLEL`. |
| Script “modelos instalados → sugerencia para el editor” | Pendiente en fase posterior. |
| Deuda técnica opcional del proxy | `httpx.AsyncClient` por petición: aceptable para MVP; si el tráfico crece tras extracción, valorar cliente reutilizado en el proceso (fuera del alcance de esta semilla salvo que el producto lo exija). |

## 15. Próxima iteración — decisiones a cerrar con el equipo

Responder en el chat o anotar acuerdos en este plan según prioridad:

1. **¿Se añade validación automática mínima?** (p. ej. job que solo ejecute `docker compose ... config` sobre los tres merges documentados). Incluir / posponer / descartar.
2. **¿Se versiona un `docker-compose.override.example.yml`** (o fragmento en el plan) para límites de Ollama en hosts compartidos? Incluir / posponer.
3. **¿Script de inventario de modelos** (salida legible para pegar en configuración del editor) es prioridad para el siguiente sprint de documentación o puede esperar a post-extracción?

**Extracción:** al copiar la carpeta fuera de la incubadora, conviene **re-ejecutar §7** en el nuevo repo y marcar los checkboxes allí o en un `CHANGELOG`/notas de release del producto, según convención del equipo destino.
