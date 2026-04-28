# API directa en Cursor (sin VPS)

Objetivo: usar `Settings -> Models` de Cursor con un endpoint API propio.

Implementación completa en este proyecto: `docs/Despliegue_API_directa_Caddy_LAN.md`.

## Realidad técnica corta

- Si configuras modelo custom en Cursor, la URL debe ser **HTTPS público enrutable**.
- `http://localhost` o `http://192.168.x.x` no suele funcionar en esa ruta.
- Sin VPS, la opción práctica es exponer tu propia API desde casa/LAN con:
  - dominio o subdominio dinámico,
  - TLS válido,
  - redirección de puerto 443 al host donde corre el proxy.

## Arquitectura recomendada

```text
Cursor (Settings -> Models)
  -> https://api.tudominio/v1
  -> Caddy (TLS)
  -> proxy Python (openai-compatible)
  -> Ollama (docker o LAN)
```

## Requisitos mínimos

1. Host con Docker donde corran `ollama` + `openai_proxy`.
2. Router con port-forward `443 -> host:443`.
3. Dominio (o DDNS) apuntando a tu IP pública.
4. Certificado TLS válido (Caddy/Let's Encrypt).

## Configuración en Cursor

En `Settings -> Models`:

- Base URL: `https://api.tudominio/v1`
- API key: la que definas en `PROXY_API_KEY` (o dummy si no proteges el proxy)
- Model name: exacto como en `ollama list` (ej. `gemma3:1b-it-qat`)

## Comprobaciones previas

Desde fuera de tu LAN (o con red móvil):

1. `GET https://api.tudominio/healthz` debe responder.
2. `GET https://api.tudominio/v1/models` debe listar modelos.
3. Solo entonces verificar en Cursor.

## Seguridad mínima

- Define `PROXY_API_KEY`.
- No expongas Ollama directo a internet; expón Caddy/proxy.
- Limita firewall a `80/443` y cierra puertos innecesarios.

## Si no tienes dominio

Usa un DDNS gratuito (DuckDNS/No-IP). Lo importante para Cursor es:

- URL pública,
- HTTPS válido,
- endpoint alcanzable desde internet.

