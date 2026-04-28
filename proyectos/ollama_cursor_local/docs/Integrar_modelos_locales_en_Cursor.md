# Integrar modelos locales en Cursor (opciones reales)

Objetivo: decidir **cómo** usar modelos locales con Cursor sin ambigüedades de arquitectura.

## 1) Resumen ejecutivo

- Si quieres usar **Cursor Settings -> Models** con API propia, necesitas una URL **HTTPS pública** enrutable.
- Para LAN cerrada sin exponer endpoint, la ruta de `Settings -> Models` no es fiable por la arquitectura remota.
- Como alternativas locales sin esa ruta remota: **Cline + Ollama** (editor) o **Aider + Ollama** (terminal).

## 2) Matriz de opciones

| Opción | Local/LAN puro | Coste externo | Dificultad | Comentario |
|---|---|---:|---:|---|
| API directa Cursor (URL custom) + HTTPS público propio | Parcial (requiere salida pública) | 0 | Media/Alta | Ruta principal si no quieres complementos. |
| Cline + Ollama | Sí | 0 | Media | Alternativa local dentro del editor. |
| Aider + Ollama | Sí | 0 | Media | Excelente para terminal/Git; complementa al editor. |
| Cursor Models (URL custom) + endpoint privado solo LAN | No (en general) | 0 | Media | Suele chocar con alcance de red en integración remota. |

## 3) Recomendación adoptada en esta incubación

Se adopta **API directa en Cursor** como línea principal para este proyecto.

Rutas ya disponibles en este proyecto:

- Guía principal: `docs/API_directa_Cursor.md`
- Descarga y tamaños de modelos: `docs/Ollama_descarga_modelos_y_tamanos.md`

## 4) Comandos base por opción

### API directa en Cursor (recomendado)

```text
# Docker (en este repo)
docker exec -it ollama_cursor_local ollama pull gemma3:1b-it-qat
docker exec -it ollama_cursor_local ollama pull qwen2.5-coder:1.5b
docker exec -it ollama_cursor_local ollama list
```

Luego configura en Cursor `Settings -> Models`:

- Base URL: `https://tu-endpoint-publico/v1`
- Modelo: exactamente el de `ollama list` (ej. `gemma3:1b-it-qat`)
- API key: la definida en tu proxy (si aplica)

### Cline + Ollama (alternativa)

```text
ollama pull qwen2.5-coder:7b
ollama list
```

Configurar proveedor `ollama` y `baseUrl` `http://localhost:11434` en la extensión.

### Aider + Ollama (alternativa terminal)

```text
python -m pip install aider-install
aider-install
ollama pull qwen2.5-coder:7b
```

Modelo sugerido en docs de Aider: `aider --model ollama_chat/<modelo>`.

## 5) Criterio de decisión rápido

- Si el objetivo es **usar el panel nativo de Cursor con API propia**: API directa con HTTPS público.
- Si el objetivo es **agente fuerte en terminal y commits**: Aider.
- Si no quieres exponer endpoint fuera de LAN: usa otra herramienta local, no `Settings -> Models`.

## 6) Próximo paso recomendado

Primero valida API directa con `gemma3:1b-it-qat` y después sube a un coder mayor según hardware (`qwen2.5-coder:7b` o superior).

