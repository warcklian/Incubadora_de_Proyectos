# Proxy Python (OpenAI-compatible) frente a Ollama y uso con Cursor

Este documento aclara **que resuelve** el proxy en `proxy/` y **que no puede resolver** respecto al editor **Cursor**, para no invertir tiempo en una expectativa imposible.

## 0. LAN, Docker, «todo local»: sí encaja con este repo

Si con **local** te refieres a **Ollama en Docker**, **proxy en la misma máquina o en la LAN**, **sin VPS** y **sin servicios de túnel de terceros**, eso **sí** es exactamente lo que el stack del proyecto cubre para:

- Cualquier cliente en tu red que hable **HTTP directo** con `http://IP-LAN:puerto` o `http://127.0.0.1:puerto`.
- Scripts, otras apps, pruebas con `curl`, integraciones en **tu** infraestructura.

**Donde choca** no es con «no entender LAN»: es con **una función concreta del editor Cursor** (configuración tipo «URL base OpenAI propia» / modelo custom) que, según la documentación y el foro del producto, **hace la petición desde los servidores del editor** hacia la URL que escribes. Esos servidores **no están en tu LAN**, por eso **no pueden abrir** solo `http://192.168.x.x` ni `https://servidor-interno.sin-internet`.

Resumen:

| Objetivo | ¿Cabe en LAN + Docker sin VPS? |
|----------|----------------------------------|
| Ollama + proxy solo para **tu red** | **Sí** (lo que ya tienes). |
| **Cursor** usando esa misma URL **solo LAN** en esa ruta de modelo custom | **No**, salvo que el producto cambie o uses otra herramienta local que no dependa de esa ruta remota. |

No hace falta VPS para vivir en LAN; hace falta VPS (o túnel, o IP pública propia) **solo si** quieres que **esa** integración remota de Cursor alcance tu modelo. Si **rechazas todo eso**, lo coherente es **no depender** de la URL custom remota de Cursor para Ollama y usar herramientas **100 % locales** para el LLM.

## 1. Que hace el proxy

- Expone una API con rutas tipo **`/v1/models`**, **`/v1/chat/completions`**, etc.
- Reenvia las peticiones al **upstream Ollama** configurado en **`OLLAMA_UPSTREAM_BASE`** (por defecto `http://127.0.0.1:11434` si ejecutas fuera de Docker).
- Opcionalmente exige **`Authorization: Bearer <PROXY_API_KEY>`** si defines `PROXY_API_KEY` en el entorno.
- Soporta respuestas **con streaming** (`"stream": true` en el JSON) y sin el.

Casos de uso **validos**:

- Unificar varios clientes en LAN contra un solo host que corre Ollama en otra IP (`OLLAMA_UPSTREAM_BASE=http://192.168.x.x:11434`).
- Poner **TLS y dominio propios** delante del proxy (nginx, Caddy, Traefik) en una maquina **con IP publica o nombre DNS publico**.
- Añadir **autenticacion** sencilla con `PROXY_API_KEY` antes de llegar a Ollama.

## 2. Lo que el proxy **no** hace (importante para Cursor)

Cuando en Cursor configuras una **URL base** de modelo tipo OpenAI, la peticion **suele originarse en la infraestructura remota del producto** (no es tu PC abriendo un socket solo hacia localhost). Por seguridad (SSRF), esa infraestructura **no** puede llamar a:

- `http://127.0.0.1/...` ni `http://localhost/...` en **tu** casa,
- `http://192.168.x.x/...`, `http://10.x.x.x/...`, etc.

**Un proxy Python escuchando solo en tu red privada o en localhost no cambia ese hecho:** la URL que Cursor intenta abrir sigue siendo **inalcanzable desde internet** si solo existe en tu LAN.

En otras palabras: el proxy **no "oculta"** la direccion local de forma que Cursor deje de aplicar sus comprobaciones de red. **Evitar o falsear** esas comprobaciones no es el objetivo de este proyecto ni una base fiable de trabajo.

## 3. Como encaja Cursor **sin** Cloudflare (u otro tercero de tuneles)

Si **no** quieres usar Cloudflare Quick Tunnel, igual necesitas que la URL que Cursor llame sea:

- **`https://...`** (TLS),
- **enrutable desde internet** hasta un proceso que tu controles (por ejemplo tu proxy Python).

Patrones habituales **licitos** (infraestructura propia):

| Patron | Idea |
|--------|------|
| **VPS + dominio + Let's Encrypt** | El proxy (o nginx delante) escucha en `https://api.tudominio.com/v1`; el mismo proxy reenvia a Ollama en tu casa por **VPN** (WireGuard, Tailscale, etc.) hacia `http://100.x.x.x:11434`. |
| **Servidor en casa con IP publica** | Menos frecuente hoy: puerto abierto, DNS dinamico, TLS con certificado; el proxy escucha en 443. |
| **Solo LAN, sin Cursor remoto** | Cualquier herramienta en la red que llame **directamente** al proxy u Ollama; **no** aplica a la ruta "URL custom" de Cursor descrita arriba. |

Ninguno de estos depende de Cloudflare; **sí** depende de que **tu** expongas un extremo HTTPS publico de confianza (o uses otra herramienta del editor que llame a Ollama **desde tu PC** sin pasar por esa ruta remota).

## 4. Arranque con Docker (Ollama + proxy en la misma red compose)

Desde `proyectos/ollama_cursor_local`:

```text
docker compose -f docker-compose.yml -f docker-compose.proxy.yml --env-file .env up -d --build
```

- Ollama: puerto host `OLLAMA_HOST_PORT` (11434 por defecto).
- Proxy: puerto host `PROXY_HOST_PORT` (8080 por defecto), upstream interno `http://ollama:11434`.

Prueba local al proxy (sin TLS, solo LAN/host):

```text
curl -s http://127.0.0.1:8080/healthz
```

**Cursor** seguira sin poder usar `http://127.0.0.1:8080/v1` como base si su arquitectura exige origen publico HTTPS: tendrias que publicar ese servicio con TLS (reverse proxy) en una URL publica.

## 5. Proxy en el host apuntando a Ollama en otro PC de la red

1. En el PC del proxy, instala dependencias (`proxy/README.md`).
2. Exporta / define:

```text
set OLLAMA_UPSTREAM_BASE=http://192.168.1.20:11434
set PROXY_API_KEY=una-clave-larga-aleatoria
python -m uvicorn app.main:app --host 0.0.0.0 --port 8080
```

3. Los clientes **en la misma LAN** pueden usar `http://IP_DEL_PROXY:8080/v1`.

Cursor con URL custom **remota** solo funcionara si esa IP:puerto es **alcanzable y HTTPS** desde donde Cursor ejecute la peticion (lo habitual: no, a menos que sea una maquina publica con TLS).

## 6. Referencias en el repo

- Codigo: `../proxy/app/main.py`
- Compose merge: `../docker-compose.proxy.yml`
- Prueba ligera de modelo: [Prueba_conexion_Cursor_Ollama_gemma3_1b.md](Prueba_conexion_Cursor_Ollama_gemma3_1b.md) (ajusta la seccion de URL publica a **tu** dominio o VPS, no a Cloudflare, si asi lo decides)
