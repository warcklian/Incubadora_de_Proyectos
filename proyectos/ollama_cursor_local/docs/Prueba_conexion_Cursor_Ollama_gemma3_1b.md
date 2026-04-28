# Prueba base de conectividad: Cursor + Ollama con `gemma3:1b-it-qat`

Guía paso a paso para **validar el cableado técnico mínimo** entre el editor **Cursor** y un modelo **Ollama** muy ligero (~**1,0 GB** en disco según la ficha del modelo en la biblioteca de Ollama). El objetivo es **conectividad y configuración base**, no sustituir a modelos grandes para tareas de código exigentes.

> Para despliegue completo recomendado de handoff (sin VPS, con Caddy + dominio/DDNS + TLS), usa como guía principal: `Despliegue_API_directa_Caddy_LAN.md`.

**Modelo acordado:** `gemma3:1b-it-qat`  
**Ficha oficial (tamaño, requisitos, ejemplos):** [https://ollama.com/library/gemma3:1b-it-qat](https://ollama.com/library/gemma3:1b-it-qat)

**Requisito de versión:** la familia Gemma 3 en Ollama indica **Ollama 0.6 o superior**. La imagen `ollama/ollama:latest` del `docker-compose.yml` del proyecto suele cumplirlo; si fallara algo específico del modelo, actualiza la imagen (`docker compose pull`).

---

## 1. Qué vas a comprobar

| Paso | Qué demuestra |
|------|----------------|
| API local responde | Ollama está arriba y el puerto del host es correcto. |
| `pull` del modelo | El identificador `gemma3:1b-it-qat` es válido y el disco tiene espacio (~1 GB + margen). |
| `POST /v1/chat/completions` | El endpoint compatible OpenAI devuelve JSON de chat (mismo formato que consumirá el editor). |
| HTTPS público + URL en Cursor | El editor puede alcanzar un **origen HTTPS público** (requisito habitual cuando la petición la completa infraestructura remota del producto). Puede ser un túnel temporal **o** tu propio dominio con TLS delante del [proxy Python](Proxy_Python_Cursor_y_red.md). |
| Chat en Cursor con ese modelo | Selección de modelo y respuesta mínima en el panel de chat (o el modo que uses con API OpenAI propia). |

---

## 2. Preparar el stack (rutas relativas al repo)

Desde la raíz del repositorio `Incubadora_de_Proyectos`:

```text
cd proyectos/ollama_cursor_local
```

Si aún no existe `.env`:

```text
copy .env.example .env
```

Revisa `OLLAMA_HOST_PORT` (por defecto **11434**). Si ese puerto está ocupado en tu máquina, cámbialo en `.env` y vuelve a levantar el compose.

Levantar Ollama:

```text
docker compose --env-file .env up -d
```

Comprueba que el contenedor sigue el nombre definido en el compose: `ollama_cursor_local`.

---

## 3. Descargar el modelo de prueba

Ejecuta **una** de estas variantes (misma operación):

```text
docker exec -it ollama_cursor_local ollama pull gemma3:1b-it-qat
```

Comprueba que termina sin error y que el modelo aparece en el listado:

```text
docker exec -it ollama_cursor_local ollama list
```

Debes ver una línea con el nombre exacto **`gemma3:1b-it-qat`**.

---

## 4. Prueba local con la API compatible OpenAI

Sustituye `11434` si cambiaste `OLLAMA_HOST_PORT`.

### Windows (PowerShell)

```powershell
$port = 11434
$body = @{
  model    = "gemma3:1b-it-qat"
  messages = @(@{ role = "user"; content = "Responde solo: OK" })
  stream   = $false
} | ConvertTo-Json -Depth 5

Invoke-RestMethod -Uri "http://127.0.0.1:$port/v1/chat/completions" `
  -Method Post -ContentType "application/json" -Body $body
```

Debes recibir un objeto JSON con `choices[0].message.content` (texto distinto de vacío).

### Linux / macOS (curl)

```sh
curl -s http://127.0.0.1:11434/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{"model":"gemma3:1b-it-qat","messages":[{"role":"user","content":"Responde solo: OK"}],"stream":false}'
```

### Versión de Ollama (opcional)

```text
curl -s http://127.0.0.1:11434/api/version
```

---

## 5. HTTPS público hacia Cursor (base mínima)

El flujo habitual documentado por el equipo del producto es: el editor no puede usar como destino final solo una IP privada o `localhost` para ciertas integraciones; hace falta una **URL HTTPS alcanzable públicamente**.

- **Opción principal del proyecto:** dominio/DDNS + Caddy + TLS, documentado en `Despliegue_API_directa_Caddy_LAN.md`.
- **Opción temporal de laboratorio:** Quick Tunnel con **cloudflared** (pasos abajo), útil para pruebas rápidas.

### 5.1 Quick Tunnel con cloudflared

1. Instala el binario **cloudflared** (distribución oficial de Cloudflare para tu SO).
2. Asegúrate de que Ollama sigue accesible en `127.0.0.1` y el puerto de `.env`.
3. Desde la raíz del repo, en **PowerShell**:

```text
pwsh -File proyectos/ollama_cursor_local/scripts/cloudflared_tunnel.ps1
```

El script lee `TUNNEL_LOCAL_PORT` o `OLLAMA_HOST_PORT` del archivo `.env` dentro de `proyectos/ollama_cursor_local/`.

4. En la salida de `cloudflared`, copia la URL del estilo:

```text
https://<subdominio-aleatorio>.trycloudflare.com
```

**Importante:** cada vez que reinicies `cloudflared`, el subdominio **cambia**. Tendrás que actualizar la misma URL en Cursor.

Mantén la ventana del túnel abierta mientras pruebas en el editor.

---

## 6. Configuración en Cursor

Rutas de menú habituales (pueden variar ligeramente según versión del editor): **Settings → Models** (o búsqueda de “OpenAI”, “Model”, “Override”).

### 6.1. URL base (OpenAI-compatible)

- Campo del tipo **Override OpenAI Base URL** (o equivalente al usar tu propia clave/API):

```text
https://<subdominio-aleatorio>.trycloudflare.com/v1
```

Si usas **dominio propio** con TLS delante del proxy Python, la forma es la misma terminando en **`/v1`**, por ejemplo `https://api.midominio.com/v1` (ver [Proxy_Python_Cursor_y_red.md](Proxy_Python_Cursor_y_red.md)).

**Sin** barra final extra después de `v1` salvo que tu cliente añada rutas relativas de forma distinta; lo habitual es terminar en **`/v1`**.

### 6.2. Clave API

Ollama en local **no exige** clave real; muchos usuarios ponen un valor simulado (p. ej. `ollama`) porque el campo del editor no admite vacío. Si tu flujo exige un token, tendrás que poner un proxy con autenticación (fuera del alcance de esta guía breve).

### 6.3. Añadir el modelo personalizado

- Añade un modelo manual cuyo identificador sea **exactamente** el que devuelve Ollama:

```text
gemma3:1b-it-qat
```

Incluye los dos puntos `:` y el guion `-`. Si el editor mostrara errores de validación del nombre, consulta el plan maestro (riesgo de normalización de caracteres) y prueba un alias en Ollama o otro tag sin símbolos conflictivos.

### 6.4. Verificación dentro del editor

Usa el botón de verificación del proveedor si existe. Luego abre **Chat**, elige el modelo **`gemma3:1b-it-qat`** y envía: “Responde solo la palabra OK”.

---

## 7. Errores frecuentes y qué hacer

| Síntoma | Causa probable | Acción |
|---------|----------------|--------|
| No conecta a `localhost` desde Cursor | Diseño del producto: destino debe ser alcanzable desde fuera de tu red | Usar túnel HTTPS y `https://…/v1`. |
| `ssrf_blocked` o similar | URL apunta a IP privada | Solo túnel o endpoint público HTTPS. |
| 502 / timeout al túnel | Ollama caído o puerto distinto | `docker compose ps`, comprobar puerto en `.env`, repetir prueba `Invoke-RestMethod` / `curl` local. |
| El túnel cambió de URL | Quick Tunnel efímero | Copiar nueva URL a Cursor + `/v1`. |
| CORS / orígenes | Petición desde otro host | Mantener `OLLAMA_ORIGINS=*` en `.env` para pruebas (ajustar en producción). |
| Modelo no encontrado | Typo o modelo no descargado | `ollama list` dentro del contenedor y mismo string en Cursor. |

---

## 8. Expectativas sobre calidad (1B)

`gemma3:1b-it-qat` es adecuado para **probar latencia, formato de respuesta y configuración**. Para **refactor serio, agente multiarchivo o razonamiento largo**, el plan del proyecto recomienda modelos coder mayores cuando el hardware lo permita; la conectividad validada aquí se reutiliza igual cambiando solo el nombre del modelo y el `pull`.

---

## 9. Checklist rápido antes de dar por buena la prueba

- [ ] `docker compose … up` sin errores.
- [ ] `ollama pull gemma3:1b-it-qat` completado.
- [ ] Prueba `v1/chat/completions` local OK.
- [ ] `cloudflared` mostrando URL `https://*.trycloudflare.com`.
- [ ] Cursor: Base URL `https://…/v1`, modelo añadido `gemma3:1b-it-qat`, respuesta en chat.

---

## 10. Referencias cruzadas en este repo

| Documento | Contenido |
|------------|-------------|
| `../README.md` | Arranque Docker, GPU opcional, enlace al plan. |
| `../Ollama_Cursor_Local_Plan.md` | Plan maestro, riesgos, criterios de aceptación. |
| `../.env.example` | Variables de puerto y CORS. |

Rutas anteriores son **relativas a la carpeta** `proyectos/ollama_cursor_local/docs/`.
