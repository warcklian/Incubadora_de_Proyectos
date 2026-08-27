# Indice del repositorio

## Cabecera

- Workspace: incubadora para planificar proyectos antes de extraerlos a workspaces de desarrollo.
- Plan raiz: `Incubadora_de_Proyectos_Plan.md`.
- Regla principal de incubacion: `.cursor/rules/incubadora-arquitecto.mdc`.

## Arbol del repositorio

```text
.
├── .cursor/rules/incubadora-arquitecto.mdc — Regla operativa para rol de arquitecto/planificador.
├── CURSORRULES/hub/README.md — Hub curado de reglas y plantillas reutilizables.
├── CURSORRULES/hub/rules/global/arquitectura-incubacion.mdc — Guia global de arquitectura en incubacion.
├── CURSORRULES/hub/rules/stack/python-react-docker.mdc — Regla por stack reutilizable.
├── CURSORRULES/hub/templates/plan/Plan_Maestro_Template.md — Plantilla base de planes.
├── CURSORRULES/reference/ — Catalogo amplio de referencia para sintetizar reglas.
├── Incubadora_de_Proyectos_Plan.md — Plan maestro de funcionamiento de esta incubadora.
├── scripts/subir_proyecto_github.ps1 — Automatiza creacion de repo, remote origin y push inicial a GitHub.
├── proyectos/
│   ├── Reglas/
│   │   ├── Reglas.md — Compilado de reglas operativas heredadas.
│   │   ├── Cursor_Regla_Modo_Minimo_Tokens.md — Regla de respuestas compactas.
│   │   └── Cursor_User_Rules_Conflictos_y_Fusion.md — Notas de conflictos/fusion de reglas.
│   ├── ollama_cursor_local/
│   │   ├── Ollama_Cursor_Local_Plan.md — Plan maestro del proyecto Ollama+Cursor local.
│   │   ├── README.md — Guia de uso del proyecto.
│   │   ├── docker-compose.yml — Orquestacion base local.
│   │   ├── docker-compose.gpu.yml — Variante con GPU.
│   │   ├── docker-compose.proxy.yml — Variante con proxy.
│   │   ├── proxy/app/main.py — Punto de entrada API proxy Python.
│   │   ├── proxy/requirements.txt — Dependencias Python del proxy.
│   │   ├── infra/caddy/Caddyfile — Configuracion de Caddy.
│   │   ├── scripts/cloudflared_tunnel.ps1 — Script de tunel para Windows.
│   │   └── docs/ — Documentacion operativa del proyecto.
│   ├── sistema_fidelidad_web/
│   │   ├── Sistema_Fidelidad_Web_Plan.md — Plan maestro de fidelidad web.
│   │   └── README.md — Contexto funcional del proyecto.
│   ├── curso_python_practico/
│   │   ├── Curso_Python_Practico_Plan.md — Plan maestro del curso (sesiones 0-20, pip `--user` sin `venv`, opcional `.exe` Windows).
│   │   └── scaffold_inicial/ — Carpeta reservada para codigo al extraer el proyecto fuera de incubadora.
│   ├── curso_practico_multi_lenguaje/
│   │   └── Curso_Practico_Multi_Lenguaje_Plan.md — Plan maestro curso adaptable por lenguaje/tecnologia (perfiles, arcos, SQL/HTML/shaders/ASM).
│   ├── curso_mql5/
│   │   └── Curso_Mql5_Plan.md — Plan maestro del curso practico de MQL5 (EAs, backtesting, optimizacion y riesgo).
│   ├── control_mascotas/
│   │   └── Control_Mascotas_Plan.md — Plan maestro de plataforma de control de mascotas con app movil, panel desktop y rutas de recogida/entrega.
│   └── Sistema_Gestion_Presupuestal/
│       └── Sistema_Gestion_Presupuestal_Plan.md — Plan maestro: partidas, 3 bloques (autorizado / compromiso / detalle de gasto), frontend-first; Oficios solo lectura.
└── agent-transcripts/ — Historial de conversaciones del agente.
```

## Puntos de entrada

- Incubacion general: `Incubadora_de_Proyectos_Plan.md`
- Regla de trabajo del arquitecto: `.cursor/rules/incubadora-arquitecto.mdc`
- Curso Python practico: `proyectos/curso_python_practico/Curso_Python_Practico_Plan.md`
- Curso multi-lenguaje (meta + perfiles): `proyectos/curso_practico_multi_lenguaje/Curso_Practico_Multi_Lenguaje_Plan.md`
- Curso MQL5 practico: `proyectos/curso_mql5/Curso_Mql5_Plan.md`
- Control de mascotas (movil + desktop + rutas): `proyectos/control_mascotas/Control_Mascotas_Plan.md`
- Sistema de Gestion Presupuestal: `proyectos/Sistema_Gestion_Presupuestal/Sistema_Gestion_Presupuestal_Plan.md`

## Ultima revision

- Fecha: 2026-08-27
- Alcance: alta de semilla `Sistema_Gestion_Presupuestal` (plan maestro frontend-first, 3 bloques presupuestales).

## Pendiente de profundizar

- `CURSORRULES/reference/` (subarbol completo muy amplio, revisar por demanda).
- `agent-transcripts/` (solo bajo necesidad de auditoria de sesiones).
