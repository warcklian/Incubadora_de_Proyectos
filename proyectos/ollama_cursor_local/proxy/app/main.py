"""
Reverse proxy OpenAI-compatible -> Ollama upstream.

Sirve para unificar URL, TLS delante (si lo pones con nginx/caddy) y API key propia.
No cambia el hecho de que un cliente remoto (p. ej. infraestructura del editor Cursor)
debe poder abrir una conexion TCP a la URL que configures: no puede ser solo una IP
privada de tu LAN si ese cliente esta fuera de tu red.
"""

from __future__ import annotations

import json
import os
from typing import Any

import httpx
from fastapi import FastAPI, HTTPException, Request, Response
from starlette.responses import StreamingResponse

app = FastAPI(title="ollama-openai-proxy", version="0.1.0")

UPSTREAM = os.environ.get("OLLAMA_UPSTREAM_BASE", "http://127.0.0.1:11434").rstrip("/")
PROXY_API_KEY = os.environ.get("PROXY_API_KEY", "").strip()
TIMEOUT = float(os.environ.get("PROXY_HTTP_TIMEOUT", "600"))

HOP_BY_HOP = {
    "host",
    "content-length",
    "connection",
    "transfer-encoding",
    "keep-alive",
    "upgrade",
    "proxy-connection",
    "te",
    "trailer",
}


def _check_auth(request: Request) -> None:
    if not PROXY_API_KEY:
        return
    auth = request.headers.get("authorization", "")
    if auth.strip() != f"Bearer {PROXY_API_KEY}":
        raise HTTPException(status_code=401, detail="Invalid or missing API key")


def _forward_headers(request: Request) -> dict[str, str]:
    out: dict[str, str] = {}
    for key, value in request.headers.items():
        if key.lower() in HOP_BY_HOP:
            continue
        out[key] = value
    return out


def _wants_stream(method: str, body: bytes) -> bool:
    if method != "POST" or not body:
        return False
    try:
        payload: Any = json.loads(body)
        if isinstance(payload, dict):
            return bool(payload.get("stream"))
    except (json.JSONDecodeError, TypeError, ValueError):
        pass
    return False


@app.get("/healthz")
async def healthz() -> dict[str, str]:
    return {"status": "ok", "upstream": UPSTREAM}


@app.api_route("/v1/{full_path:path}", methods=["GET", "POST", "DELETE"])
async def proxy_v1(full_path: str, request: Request) -> Response:
    _check_auth(request)
    target = f"{UPSTREAM}/v1/{full_path}"
    if request.url.query:
        target = f"{target}?{request.url.query}"

    headers = _forward_headers(request)
    method = request.method.upper()
    body: bytes | None = None
    if method != "GET":
        body = await request.body()

    wants_stream = _wants_stream(method, body or b"")

    client = httpx.AsyncClient(timeout=TIMEOUT)
    try:
        req = client.build_request(method, target, headers=headers, content=body)
        resp = await client.send(req, stream=True)
        try:
            if wants_stream:
                if resp.status_code >= 400:
                    err = await resp.aread()
                    await resp.aclose()
                    await client.aclose()
                    return Response(
                        content=err,
                        status_code=resp.status_code,
                        media_type=resp.headers.get("content-type", "application/json"),
                    )

                media = resp.headers.get("content-type", "text/event-stream")
                status = resp.status_code

                async def body_iter():
                    try:
                        async for chunk in resp.aiter_bytes():
                            yield chunk
                    finally:
                        await resp.aclose()
                        await client.aclose()

                return StreamingResponse(
                    body_iter(),
                    status_code=status,
                    media_type=media,
                )

            data = await resp.aread()
            await resp.aclose()
            await client.aclose()
            return Response(
                content=data,
                status_code=resp.status_code,
                media_type=resp.headers.get("content-type", "application/json"),
            )
        except Exception:
            await resp.aclose()
            await client.aclose()
            raise
    except Exception:
        await client.aclose()
        raise
