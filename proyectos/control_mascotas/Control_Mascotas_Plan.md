# Control de Mascotas — Plan maestro

**Estado:** listo para handoff tecnico  
**Ultima actualizacion:** 2026-04-27  
**Ruta canonica:** `proyectos/control_mascotas/Control_Mascotas_Plan.md`

## 1) Contexto y objetivo

Construir una plataforma de gestion de mascotas que combine:

- Aplicacion movil para tutores y conductores/cuidadores.
- Panel web/desktop para operacion desde computadora (despacho, rutas, soporte, reportes).
- Perfiles completos de mascotas y tutores.
- Logistica de recogida y entrega (pet taxi) con trazabilidad.

El objetivo del MVP es centralizar operacion, seguridad y comunicacion en un solo sistema para reducir ausencias en citas, optimizar rutas y elevar confianza del tutor.

## 2) No-objetivos (MVP)

- No incluir telemedicina veterinaria en tiempo real.
- No incluir marketplace abierto con cualquier cuidador sin verificacion.
- No incluir algoritmos avanzados de IA para ruteo dinamico multi-ciudad en tiempo real.
- No incluir integracion con wearables de mascotas en la primera version.

## 3) Actores y necesidades

### 3.1 Tutor (cliente)
- Registrar mascotas y documentos (vacunas, alergias, notas medicas).
- Solicitar recogida/entrega o traslado a destino (veterinaria, guarderia, hogar).
- Ver estado del servicio y ubicacion del conductor.
- Recibir evidencia del servicio (foto, hora, checklist).

### 3.2 Operador de escritorio (backoffice)
- Aprobar perfiles/documentacion.
- Crear y reasignar servicios.
- Planificar rutas de uno o varios servicios.
- Monitorear incidencias, tiempos y cumplimiento.

### 3.3 Conductor/Cuidador
- Ver ruta asignada y checklist por mascota.
- Confirmar hitos (recogido, en traslado, entregado).
- Reportar incidencias y cargar evidencias.

### 3.4 Administrador
- Gestionar roles, permisos, tarifas, zonas y reglas operativas.
- Consultar metricas de operacion, calidad y finanzas.

## 4) Benchmark de aplicaciones similares (investigacion web)

### 4.1 Referencias revisadas

1. [Paw Partner](https://pawpartner.com/)  
2. [Pawfinity - Rich Client and Pet Profiles](https://www.pawfinity.com/features/rich-client-pet-profiles/)  
3. [Fetch! Pet Care - Pet Transport](https://fetchpetcare.com/services/pet-transport/)  
4. [Leash - Pet Taxi](https://apps.apple.com/us/app/leash-pet-taxi-ride-service/id6444367084)  
5. [Gespet - software transporte de animales](https://gespet.com/blog/posts/es/2020/software-transporte-de-animales.php)

### 4.2 Caracteristicas clave observadas

- **Perfiles enriquecidos:** historial, vacunas, alimentacion, medicacion, notas de comportamiento.
- **Reserva/autogestion cliente:** agenda, cambios, pagos, paquetes.
- **Operacion de staff:** calendario con solapamientos, tareas, seguimiento por mascota.
- **Pet taxi:** programacion de viajes, GPS, actualizaciones, evidencia en app.
- **Seguridad operativa:** verificacion de conductor, requisitos de seguro/licencia.
- **Comunicacion:** mensajeria y notificaciones push/SMS.

### 4.3 Funcionalidades a implementar (adoptar)

- Perfil de mascota y tutor con documentos y checklist de seguridad previo al servicio.
- Programacion de servicio de recogida/entrega con ventana horaria.
- Seguimiento de ruta y estado del servicio con hitos operativos.
- Evidencia digital (foto, timestamp, firma o confirmacion del tutor).
- Panel desktop para despacho de rutas y monitoreo en vivo.
- Registro de incidencias y bitacora completa por servicio.

### 4.4 Diferenciador propuesto

Diseño **desktop-first para operacion** + **movil-first para campo** con motor de reglas logisticas (zonas, capacidad por vehiculo, restricciones por tipo de mascota), priorizando trazabilidad de extremo a extremo.

## 5) Alcance por fases

## Fase 0 — Descubrimiento y diseño funcional
- [ ] Mapa de procesos operativos (alta cliente, reserva, recogida, entrega, cierre).
- [ ] Catalogo de reglas de negocio por zona/servicio.
- [ ] Prototipo navegable de app movil y panel desktop.
- [ ] Definir SLA operativos (tiempo maximo de asignacion y entrega).

## Fase 1 — MVP operativo (objetivo inicial)
- [ ] Autenticacion y roles (admin, operador, conductor, tutor).
- [ ] Perfiles de tutor y mascota (incluye vacunas/notas/alertas).
- [ ] Solicitud de servicio con origen, destino, horario y observaciones.
- [ ] Asignacion manual desde panel desktop.
- [ ] Ruta basica por conductor (lista de paradas ordenada).
- [ ] Estados del servicio: creado, asignado, en camino, recogido, entregado, cerrado, incidencia.
- [ ] Evidencias (foto + geolocalizacion + hora).
- [ ] Notificaciones push para cambios de estado.
- [ ] Historial por mascota y por tutor.

## Fase 2 — Optimizacion operativa
- [ ] Sugerencia automatica de rutas (heuristica por distancia/ventana horaria).
- [ ] Reasignacion por contingencia (ausencia conductor/trafico).
- [ ] Tarifas por zona/distancia/tipo de servicio.
- [ ] Dashboard de KPI (cumplimiento, puntualidad, incidencias, costo por ruta).

## Fase 3 — Escalamiento y ecosistema
- [ ] Integracion con pasarela de pagos.
- [ ] Mensajeria bidireccional in-app y plantillas.
- [ ] Integracion opcional SMS/WhatsApp para avisos criticos.
- [ ] APIs para terceros (veterinarias/guarderias aliadas).

## 6) Arquitectura propuesta

## 6.1 Componentes
- **App movil tutor (iOS/Android):** solicitudes, seguimiento, notificaciones.
- **App movil conductor:** ruta, estados, incidencias, evidencia.
- **Panel web/desktop operador:** despacho, monitoreo, reportes.
- **Backend API:** logica de negocio, autenticacion, asignacion, trazabilidad.
- **Base de datos transaccional:** usuarios, mascotas, servicios, eventos.
- **Servicio de mapas/ruteo:** geocodificacion, distancia estimada, ETAs.
- **Sistema de notificaciones:** push y opcional SMS.

## 6.2 Stack sugerido (v1)
- Frontend desktop: React + TypeScript.
- App movil: React Native.
- Backend: Node.js (NestJS o Express tipado).
- DB: PostgreSQL.
- Cache/colas: Redis (eventos de estado/notificaciones).
- Infraestructura: Docker + entorno cloud administrado.

## 6.3 Flujo principal (alto nivel)
1. Tutor crea solicitud de servicio.
2. Operador valida y asigna conductor/ruta.
3. Conductor inicia trayecto y marca hitos.
4. Sistema notifica al tutor cada cambio.
5. Servicio se cierra con evidencia y feedback.

## 6.4 Conectividad entre PC (panel), Android e iPhone

No hace falta que la PC y los celulares se conecten entre si directamente. El modelo habitual y el recomendado aqui es **hub en la nube**:

- **Panel en la computadora:** navegador web (o app de escritorio embebida) que habla por **HTTPS** con el mismo backend que las apps moviles.
- **Apps Android e iOS:** consumen la **misma API** (REST o GraphQL) sobre HTTPS; autenticacion con tokens (por ejemplo JWT de corta duracion + refresh) o flujo OAuth2 segun se defina en implementacion.
- **Sincronizacion de datos:** toda la verdad de negocio vive en el servidor (PostgreSQL); PC y moviles solo son clientes. Asi operador, conductor y tutor ven el mismo servicio, estados y bitacora.
- **Tiempo casi real (mapa, estado en vivo):** opcional en fases posteriores al MVP minimo, con **WebSocket** o **SSE** desde el backend; el panel y las apps se suscriben al mismo canal logico por `servicio_id` o por conductor.
- **Notificaciones push:** fuera de la app abierta, Android usa **FCM**; iOS usa **APNs**. Requiere proyecto en consola de Apple (certificados/claves) y configuracion en el proveedor de push (por ejemplo Firebase Cloud Messaging como puerta unica hacia FCM y APNs).
- **Subida de fotos y documentos:** desde movil hacia **almacenamiento de objetos** (S3 compatible, Azure Blob, etc.) con URLs firmadas o flujo backend que reciba el archivo y lo guarde; nunca depender de que la PC este encendida para que el movil funcione.

**Resumen:** la "conexion" es **internet + tu API publica**; la PC no es el centro de la red de dispositivos.

## 6.5 Hosting, dominio y entornos

**Produccion (cuando salga a usuarios reales):**

- **Hosting:** si. Necesitas un lugar donde ejecutar el **backend**, la **base de datos**, **Redis** (si aplica), workers de notificaciones y el **almacenamiento** de archivos. Opciones tipicas: VPS (Docker), Kubernetes administrado, o PaaS (Render, Fly.io, Railway, Heroku-like, AWS ECS, etc.) segun presupuesto y equipo.
- **Dominio:** muy recomendable. Sirve para **HTTPS** con certificado (Let's Encrypt u otro), marca confiable en el panel y en enlaces profundos, y para separar servicios por subdominio (por ejemplo `api.tu-dominio.com`, `app.tu-dominio.com` para el panel SPA).
- **Certificados TLS:** obligatorio en produccion para API y panel; las tiendas (Apple) y buenas practicas de seguridad lo exigen para datos personales y ubicacion.

**Desarrollo y pruebas internas:**

- Puede bastar **localhost** en la PC del desarrollador mas un **tinel HTTPS** (ngrok, Cloudflare Tunnel, etc.) para probar apps moviles contra un backend que no esta en IP publica fija.
- Un **dominio propio** no es estrictamente obligatorio el primer dia de codigo, pero si lo es antes de **beta cerrada** o publicacion en tiendas, para evitar reconfigurar URLs y certificados en clientes.

**Checklist tecnico ligado a esto (anadir a Bloque A al implementar):**

- [ ] DNS del dominio apuntando al balanceador o al servidor.
- [ ] TLS terminado en load balancer o reverse proxy (Caddy, Nginx, Traefik).
- [ ] Variables de entorno por ambiente (`dev`, `staging`, `prod`) sin secretos en el repo.
- [ ] Cuenta Apple Developer + proyecto FCM (o equivalente) para push en iOS y Android.

## 7) Modelo de datos inicial (entidades)

- **Usuario:** id, rol, contacto, estado, credenciales.
- **Tutor:** usuario_id, direccion principal, contactos de emergencia.
- **Mascota:** tutor_id, nombre, especie, raza, edad, peso, alertas medicas.
- **DocumentoMascota:** mascota_id, tipo, vigencia, url_archivo, validado_por.
- **ServicioTraslado:** mascota_id, origen, destino, ventana_inicio, ventana_fin, estado.
- **AsignacionRuta:** servicio_id, conductor_id, orden_parada, ETA, ETA_real.
- **EventoServicio:** servicio_id, tipo_evento, fecha_hora, geo, evidencia_url.
- **Incidencia:** servicio_id, categoria, severidad, descripcion, estado_resolucion.

## 8) Contratos funcionales clave

### 8.1 Crear perfil de mascota
- Entrada: datos de mascota + contactos + documentos opcionales.
- Validaciones: campos obligatorios, formato de fecha, vigencia de vacunas.
- Salida: perfil creado con estado `pendiente_validacion` o `activo`.

### 8.2 Crear solicitud de traslado
- Entrada: mascota_id, origen, destino, ventana_horaria, notas.
- Validaciones: mascota activa, zona cubierta, horario permitido.
- Salida: servicio en estado `creado` con identificador unico.

### 8.3 Confirmar recogida/entrega
- Entrada: servicio_id, accion (`recogida` o `entrega`), geo, foto.
- Validaciones: conductor asignado, secuencia de estados valida.
- Salida: estado actualizado + evento trazable + notificacion.

## 9) Reglas operativas y de negocio

- Un conductor no puede tener dos servicios en estado `recogido` con ventanas incompatibles.
- No se puede confirmar entrega sin haber confirmado recogida.
- Mascotas con alerta critica requieren checklist extra antes de asignacion.
- Si ETA se desvía > X minutos, generar alerta a operador y tutor.
- Toda incidencia de severidad alta obliga cierre supervisado por operador.

## 10) Seguridad, privacidad y cumplimiento

- Cifrado en transito (TLS) y en reposo para datos sensibles.
- Control de acceso por rol (RBAC) con auditoria de acciones.
- Minimizar datos personales visibles por rol.
- Politica de retencion de evidencia (fotos, geodatos) con plazo configurable.
- Consentimiento explicito para geolocalizacion y notificaciones.

## 11) Criterios de aceptacion (medibles)

### MVP funcional
- [ ] Se puede registrar tutor y al menos una mascota con documentos.
- [ ] Se puede crear servicio de traslado y asignarlo desde panel desktop.
- [ ] El conductor puede completar flujo completo de estados en app.
- [ ] El tutor recibe notificaciones de cada hito critico.
- [ ] Cada servicio cerrado conserva bitacora de eventos consultable.

### MVP calidad
- [ ] Tasa de exito de cambios de estado > 99% en pruebas internas.
- [ ] Tiempo medio de carga de pantallas principales < 2.5 s en red estable.
- [ ] 0 errores criticos abiertos para flujos de recogida/entrega al cierre de fase.

## 12) Verificacion y pruebas

- Pruebas unitarias backend en reglas de estado y validaciones.
- Pruebas de integracion API-DB para ciclo completo de servicio.
- Pruebas E2E minimo:
  - Alta tutor y mascota.
  - Creacion y asignacion de servicio.
  - Ejecucion de ruta con recogida/entrega.
  - Cierre con evidencia y notificacion.
- Pruebas manuales en movil con geolocalizacion real/simulada.
- Smoke test diario del panel desktop de despacho.

## 13) Riesgos y mitigaciones

- **Riesgo:** geolocalizacion inestable en campo.  
  **Mitigacion:** guardar eventos offline y sincronizar al recuperar red.
- **Riesgo:** informacion incompleta de mascota.  
  **Mitigacion:** campos obligatorios + validacion previa al primer servicio.
- **Riesgo:** sobreasignacion de conductores en horas pico.  
  **Mitigacion:** tablero de capacidad y alertas preventivas.
- **Riesgo:** rechazo de usuarios por friccion inicial.  
  **Mitigacion:** onboarding corto + plantillas precargadas.

## 14) Orden de implementacion recomendado

- [ ] **Bloque A (base tecnica):**
  - [ ] Repositorios separados (backend, panel, movil) o monorepo.
  - [ ] Autenticacion, roles y estructura de datos base.
  - [ ] Definir y provisionar **hosting** (API, DB, Redis, objetos) y **dominio** + TLS para entorno staging/prod.
  - [ ] Configurar **push** (FCM + APNs) y URLs base de API por ambiente en apps.
- [ ] **Bloque B (core de negocio):**
  - [ ] Perfiles tutor/mascota.
  - [ ] Solicitud de servicio.
  - [ ] Estados y bitacora de eventos.
- [ ] **Bloque C (operacion):**
  - [ ] Panel desktop de despacho.
  - [ ] App conductor (ruta + hitos + evidencia).
  - [ ] Notificaciones a tutor.
- [ ] **Bloque D (calidad y salida):**
  - [ ] E2E de flujo completo.
  - [ ] KPI basicos y reporte operativo.
  - [ ] Hardening de seguridad y privacidad.

## 15) Checklist de extraccion a workspace productivo

- [ ] Crear repo del producto (fuera de incubadora) con estructura acordada.
- [ ] Copiar este plan maestro como fuente de verdad inicial.
- [ ] Definir backlog tecnico desde seccion 14.
- [ ] Configurar CI/CD, ambientes y secretos.
- [ ] Iniciar implementacion por Bloque A.

## 16) Decisiones pendientes (para cerrar antes de construir)

- [ ] Region inicial de lanzamiento (ciudad/pais y cobertura).
- [ ] Metodo de pago MVP (sin pago, transferencia, pasarela).
- [ ] Politica de seguros/responsabilidad legal por traslado.
- [ ] Modelo de precios (por distancia, por zona o tarifa plana).
- [ ] Proveedor de **hosting** y de **DNS/dominio** (mismo proveedor o separado: por ejemplo dominio en registrador + DNS hacia cloud).

