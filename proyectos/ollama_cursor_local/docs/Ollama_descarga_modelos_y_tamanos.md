# Ollama: comandos para descargar modelos y tamaños orientativos

Los **tamaños en disco** dependen de la **etiqueta** (cuantización, variante QAT, etc.) y de las actualizaciones del catálogo. La fuente oficial por modelo es la biblioteca: [https://ollama.com/library](https://ollama.com/library) (cada ficha muestra el tamaño del manifiesto actual).

**RAM / VRAM en ejecución** suele ser **mayor** que el archivo en disco mientras el modelo está cargado; usa la tabla como **orden de magnitud** para decidir la descarga, y prueba con `ollama ps` tras inferir.

---

## 1. Comandos básicos (Ollama en el host, sin Docker)

| Acción | Comando |
|--------|---------|
| Descargar un modelo | `ollama pull <nombre:etiqueta>` |
| Listar modelos locales | `ollama list` |
| Modelos en uso / memoria | `ollama ps` |
| Detalle de un modelo ya descargado | `ollama show <nombre:etiqueta>` |
| Eliminar un modelo del disco | `ollama rm <nombre:etiqueta>` |
| Comprobar que el servicio responde | `curl -s http://127.0.0.1:11434/api/tags` |

Ejemplo:

```text
ollama pull gemma3:1b-it-qat
ollama list
ollama show gemma3:1b-it-qat
```

---

## 2. Comandos con Docker (este repo, contenedor `ollama_cursor_local`)

Sustituye el nombre del contenedor si lo cambiaste en `docker-compose.yml`.

| Acción | Comando |
|--------|---------|
| Descargar | `docker exec -it ollama_cursor_local ollama pull <nombre:etiqueta>` |
| Listar | `docker exec -it ollama_cursor_local ollama list` |
| En uso | `docker exec -it ollama_cursor_local ollama ps` |
| Detalle | `docker exec -it ollama_cursor_local ollama show <nombre:etiqueta>` |
| Eliminar | `docker exec -it ollama_cursor_local ollama rm <nombre:etiqueta>` |

Ejemplo:

```text
docker exec -it ollama_cursor_local ollama pull gemma3:1b-it-qat
docker exec -it ollama_cursor_local ollama pull nomic-embed-text
docker exec -it ollama_cursor_local ollama list
```

Si el contenedor no existe aún: desde `proyectos/ollama_cursor_local` ejecuta `docker compose --env-file .env up -d`.

---

## 3. Tabla orientativa (disco aproximado, según fichas públicas)

Los valores son **indicativos** tomados de las fichas de Ollama en su momento; **confirma** en la página del modelo antes de descargar en enlaces del tipo `https://ollama.com/library/<nombre>`.

| Modelo (ejemplo de etiqueta) | Tamaño en disco (orden de magnitud) | Uso típico |
|-----------------------------|--------------------------------------|------------|
| `gemma3:270m-it-qat` | ~0,24 GB | Pruebas mínimas, muy ligero |
| `gemma3:1b` | ~0,8 GB | Texto, poco coste |
| `gemma3:1b-it-qat` | ~1,0 GB | Pruebas de flujo de API directa (recomendado en este repo para cableado) |
| `gemma3:1b-it-q8_0` | ~1,1 GB | Un poco más pesado que QAT 1B |
| `qwen2.5-coder:1.5b` | orden 1 GB (ver ficha) | Autocompletado muy ligero |
| `qwen2.5-coder:7b` | orden 4–5 GB (ver ficha) | Código razonable en GPU/CPU según cuantización |
| `nomic-embed-text` | ~0,27 GB | Embeddings para flujos locales que lo requieran |

Modelos **mayores** (12B, 32B, 70B, etc.) suelen ir de **varios GB a decenas de GB**: revisa siempre la ficha y tu RAM/VRAM disponible.

---

## 4. Cómo decidir qué descargar

1. **Disco:** suma el tamaño de la ficha + margen (actualizaciones, varios modelos).
2. **RAM/VRAM:** etiquetas más grandes o menos cuantizadas exigen más memoria en carga; si falla por memoria, prueba una etiqueta más pequeña o reduce contexto en tu cliente.
3. **Tarea:** pruebas de integración → `gemma3:1b-it-qat` o `gemma3:270m-it-qat`; código diario → modelos **coder** (p. ej. familia `qwen2.5-coder`).
4. **Embeddings** (opcional): `nomic-embed-text` suele ser pequeño y habitual.

---

## 5. Buscar más modelos y tamaños

- Explorar por nombre: [https://ollama.com/search](https://ollama.com/search)
- Página de un modelo (ejemplo Gemma 3): [https://ollama.com/library/gemma3](https://ollama.com/library/gemma3) → pestaña **Tags** con tamaños por etiqueta.

---

## 6. Rutas relativas en este repo

Este archivo: `proyectos/ollama_cursor_local/docs/Ollama_descarga_modelos_y_tamanos.md`.

Guías relacionadas: [API_directa_Cursor.md](API_directa_Cursor.md), [Prueba_conexion_Cursor_Ollama_gemma3_1b.md](Prueba_conexion_Cursor_Ollama_gemma3_1b.md).
