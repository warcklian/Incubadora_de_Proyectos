# Proxy OpenAI-compatible (Python)

Reenvia `GET/POST/DELETE` bajo `/v1/*` hacia Ollama (`OLLAMA_UPSTREAM_BASE`), incluido `chat/completions` con y sin `stream`.

## Ejecución local (sin segundo contenedor)

Desde `proyectos/ollama_cursor_local/proxy`:

```text
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
set OLLAMA_UPSTREAM_BASE=http://127.0.0.1:11434
python -m uvicorn app.main:app --host 127.0.0.1 --port 8080
```

Salud: `GET http://127.0.0.1:8080/healthz`

## Docker

Ver `../docker-compose.proxy.yml` y la guia `../docs/Proxy_Python_Cursor_y_red.md`.
