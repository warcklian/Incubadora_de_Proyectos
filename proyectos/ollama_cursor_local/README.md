# Ollama + uso desde editor (stack local)

Semilla para **levantar Ollama** con Docker (CPU por defecto, **GPU opcional**), **sin fijar VRAM en megabytes**: el uso de memoria de vídeo lo determina el **modelo y su etiqueta de cuantización** (elige el tamaño según la tarjeta disponible).

- Plan maestro: [Ollama_Cursor_Local_Plan.md](Ollama_Cursor_Local_Plan.md) (`proyectos/ollama_cursor_local/Ollama_Cursor_Local_Plan.md` respecto a la raíz del repositorio).
- **Prueba Cursor + modelo ~1 GB:** [docs/Prueba_conexion_Cursor_Ollama_gemma3_1b.md](docs/Prueba_conexion_Cursor_Ollama_gemma3_1b.md) (modelo `gemma3:1b-it-qat`, túnel HTTPS, checklist).
- **API directa para Cursor:** [docs/API_directa_Cursor.md](docs/API_directa_Cursor.md).
- **Despliegue completo sin VPS (Caddy + TLS + proxy + Ollama):** [docs/Despliegue_API_directa_Caddy_LAN.md](docs/Despliegue_API_directa_Caddy_LAN.md).
- **Checklist de ejecución en oficina (go/no-go):** sección 10 de [docs/Despliegue_API_directa_Caddy_LAN.md](docs/Despliegue_API_directa_Caddy_LAN.md).
- **Opciones de integración local en Cursor (comparativa):** [docs/Integrar_modelos_locales_en_Cursor.md](docs/Integrar_modelos_locales_en_Cursor.md).

## Requisitos

- Docker y Docker Compose v2.
- Opcional: NVIDIA Container Toolkit (Linux) o cadena GPU en Docker Desktop + WSL2, si usarás `docker-compose.gpu.yml`.

## Puesta en marcha (rutas relativas a la raíz del repo)

```text
cd proyectos/ollama_cursor_local
copy .env.example .env
docker compose --env-file .env up -d
```

Con GPU (si tu entorno lo soporta):

```text
docker compose -f docker-compose.yml -f docker-compose.gpu.yml --env-file .env up -d
```

### Descarga de modelos y tamaños

Guía detallada (comandos `pull` / `list` / `show` / `rm`, Docker vs host, **tabla de tamaños** para elegir modelo): [docs/Ollama_descarga_modelos_y_tamanos.md](docs/Ollama_descarga_modelos_y_tamanos.md).

**Ollama en Docker (este proyecto):**

```text
docker exec -it ollama_cursor_local ollama pull gemma3:1b-it-qat
docker exec -it ollama_cursor_local ollama list
```

**Ollama instalado en el sistema (sin Docker):**

```text
ollama pull gemma3:1b-it-qat
ollama list
```

- **Solo probar flujo de conexión (~1 GB en disco):** `gemma3:1b-it-qat` — también en [docs/Prueba_conexion_Cursor_Ollama_gemma3_1b.md](docs/Prueba_conexion_Cursor_Ollama_gemma3_1b.md).
- **Embeddings (opcional):** `docker exec -it ollama_cursor_local ollama pull nomic-embed-text` (tamaño pequeño; ver tabla en la guía de descargas).

API compatible OpenAI (desde el host): `http://127.0.0.1:${OLLAMA_HOST_PORT:-11434}/v1`

## Proxy OpenAI-compatible en Python (opcional)

Sirve de **pasarela** hacia Ollama (misma maquina, Docker o **otra IP de la red**). **No** sustituye la necesidad de un **HTTPS publico** si el editor Cursor solo acepta URLs alcanzables desde internet para esa integracion; detalle en [docs/Proxy_Python_Cursor_y_red.md](docs/Proxy_Python_Cursor_y_red.md).

```text
docker compose -f docker-compose.yml -f docker-compose.proxy.yml --env-file .env up -d --build
```

Variables: ver `.env.example` (`PROXY_HOST_PORT`, `OLLAMA_UPSTREAM_BASE`, `PROXY_API_KEY`).

## Edge HTTPS sin VPS (recomendado para API directa en Cursor)

```text
docker compose -f docker-compose.yml -f docker-compose.proxy.yml -f docker-compose.edge.yml --env-file .env up -d --build
```

Detalle operativo: [docs/Despliegue_API_directa_Caddy_LAN.md](docs/Despliegue_API_directa_Caddy_LAN.md).

## Túnel para el editor (HTTPS público)

Muchas integraciones del editor envían la petición desde infraestructura remota y **no aceptan solo `localhost`**. Un Quick Tunnel gratuito:

1. Instala `cloudflared` (binario de Cloudflare).
2. Ejecuta el script desde la raíz del repo (PowerShell en Windows):

```text
pwsh -File proyectos/ollama_cursor_local/scripts/cloudflared_tunnel.ps1
```

3. Copia la URL `https://….trycloudflare.com` y configúrala en el editor como base `…/v1`, más el nombre exacto del modelo Ollama.

En Linux/macOS:

```text
sh proyectos/ollama_cursor_local/scripts/cloudflared_tunnel.sh
```

## Archivos opcionales / fallback

- `scripts/cloudflared_tunnel.ps1`
- `scripts/cloudflared_tunnel.sh`

Estos scripts son solo para prueba rápida temporal.  
Para extracción/migración como flujo principal, prioriza `docs/Despliegue_API_directa_Caddy_LAN.md`.

## Extracción para desarrollo

Abre `proyectos/ollama_cursor_local` como carpeta raíz de otro workspace si quieres iterar scripts o documentación sin mezclar con el resto de la incubadora.
