# Despliegue detallado: API directa Cursor + Ollama (Caddy, sin VPS)

Esta guía implementa la ruta pedida: **usar `Settings -> Models` en Cursor** con un endpoint propio.

## 1) Arquitectura final

```text
Cursor
  -> https://api.tudominio/v1
  -> Caddy (TLS automático)
  -> openai_proxy (FastAPI)
  -> Ollama (Docker o LAN)
```

Archivos implicados en el proyecto:

- `docker-compose.yml`
- `docker-compose.proxy.yml`
- `docker-compose.edge.yml`
- `infra/caddy/Caddyfile`
- `.env` (copiado de `.env.example`)

## 2) Requisitos de red

1. Dominio o DDNS (ej. `api.tudominio.com`) apuntando a tu IP pública.
2. Router con redirección:
   - TCP `80 -> host:80`
   - TCP `443 -> host:443`
3. Firewall del host permitiendo 80/443 de entrada.

Sin estos tres puntos, Cursor no llegará al endpoint.

## 3) Preparar variables en `.env`

Desde `proyectos/ollama_cursor_local`:

```text
copy .env.example .env
```

Configura como mínimo:

```text
# Proxy
PROXY_API_KEY=pon_una_clave_larga_aleatoria
OLLAMA_UPSTREAM_BASE=http://ollama:11434

# Edge HTTPS
EDGE_DOMAIN=api.tudominio.com
EDGE_UPSTREAM_HOST=openai_proxy
EDGE_UPSTREAM_PORT=8080
```

Opcional (auth HTTP adicional en Caddy):

```text
# genera hash: docker run --rm caddy:2.8 caddy hash-password --plaintext "tu_password"
EDGE_BASIC_AUTH_BCRYPT=$2a$...
```

## 4) Levantar stack completo

```text
docker compose -f docker-compose.yml -f docker-compose.proxy.yml -f docker-compose.edge.yml --env-file .env up -d --build
```

Verifica contenedores:

```text
docker compose ps
```

## 5) Pruebas locales y externas

### 5.1 Local en host

```text
curl -s http://127.0.0.1:8080/healthz
curl -s http://127.0.0.1:8080/v1/models -H "Authorization: Bearer TU_PROXY_API_KEY"
```

### 5.2 HTTPS público (desde red móvil u otra red)

```text
curl -s https://api.tudominio.com/healthz
curl -s https://api.tudominio.com/v1/models -H "Authorization: Bearer TU_PROXY_API_KEY"
```

Si esto falla, **no** pases a Cursor todavía.

## 6) Configurar Cursor (Settings -> Models)

En el modelo custom:

- Base URL: `https://api.tudominio.com/v1`
- API key: `TU_PROXY_API_KEY`
- Model name: exacto como `ollama list` (ejemplo: `gemma3:1b-it-qat`)

Prueba primero con modelo ligero:

```text
docker exec -it ollama_cursor_local ollama pull gemma3:1b-it-qat
```

## 7) Comandos de operación diaria

Descargar modelos:

```text
docker exec -it ollama_cursor_local ollama pull qwen2.5-coder:7b
docker exec -it ollama_cursor_local ollama list
docker exec -it ollama_cursor_local ollama ps
```

Reiniciar stack:

```text
docker compose -f docker-compose.yml -f docker-compose.proxy.yml -f docker-compose.edge.yml --env-file .env restart
```

Parar stack:

```text
docker compose -f docker-compose.yml -f docker-compose.proxy.yml -f docker-compose.edge.yml --env-file .env down
```

## 8) Fallos típicos

| Síntoma | Revisión |
|---|---|
| Cursor no verifica modelo | `https://.../v1/models` no responde desde fuera. |
| TLS no emite certificado | DNS no apunta al host o puertos 80/443 cerrados. |
| 401 Unauthorized | API key en Cursor distinta a `PROXY_API_KEY`. |
| Timeout | NAT/firewall/router bloqueando puertos. |
| Modelo no encontrado | Falta `ollama pull` del tag exacto. |

## 9) Seguridad mínima recomendada

- Mantener `PROXY_API_KEY` siempre activa.
- No exponer `11434` ni `8080` a internet; solo 80/443 del edge.
- Rotar claves periódicamente.
- Si habilitas `basicauth` en Caddy, tendrás doble barrera.

## 10) Checklist rápido para mañana en oficina (go/no-go)

### A. Antes de tocar Docker (5 minutos)

- [ ] Confirmar con IT si se permite entrada a `80` y `443` hacia el equipo objetivo.
- [ ] Confirmar si la red de oficina está detrás de CGNAT o proxy corporativo.
- [ ] Confirmar que tu dominio/subdominio apunta a la IP pública vigente (`nslookup`).

Si A falla, no pierdas tiempo en Caddy directo: usa túnel temporal como fallback.

### B. Ejecución técnica (20-30 minutos)

1. Copiar `.env.example` a `.env` y rellenar:
   - `EDGE_DOMAIN`
   - `PROXY_API_KEY`
2. Levantar stack:
   ```text
   docker compose -f docker-compose.yml -f docker-compose.proxy.yml -f docker-compose.edge.yml --env-file .env up -d --build
   ```
3. Verificar local:
   - `http://127.0.0.1:8080/healthz`
   - `http://127.0.0.1:8080/v1/models` con `Bearer`
4. Verificar público (desde red móvil):
   - `https://<dominio>/healthz`
   - `https://<dominio>/v1/models` con `Bearer`
5. Solo si el paso 4 pasa, configurar Cursor.

### C. Configuración en Cursor (5 minutos)

- Base URL: `https://<dominio>/v1`
- API key: `PROXY_API_KEY`
- Modelo: nombre exacto de `ollama list`

### D. Criterio de éxito

- Cursor verifica proveedor/modelo y devuelve respuesta sin `ssrf_blocked`, `network error` ni `provider unreachable`.

