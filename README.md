# Proyecto de muebles a medida

**Estado:** Fase 1 funcional de punta a punta. Incluye configurador 3D, backend con base de datos, autenticación, panel administrativo, cotizaciones en PDF, aceptación del cliente, pedidos y seguimiento de producción. El configurador trabaja en **cm o mm**, maneja tableros de **4, 15, 18 y 36 mm**, tiene **asistente conversacional**, calcula **láminas y despiece con nesting**, y el panel permite **editar catálogo, reglas de precio, ítems y revisiones de cotización**, además de descargar **ficha técnica, lista de corte CSV, nesting PDF y G-code CNC básico**. Las notificaciones automáticas por correo, WhatsApp y Telegram quedan registradas y se envían cuando se configuran sus credenciales.

También incluye un **estudio de nuevos muebles** (clóset en L, cocina lineal, cocina en L, recepción, vitrina, mueble de oficina y escritorio) con **configuración independiente por módulo**, vista interior de muebles y cajones, **mesón en mármol**, un **marketplace con comparación de ofertas de talleres** y un **envoltorio de escritorio Tauri 2 con backend empaquetado**. El marketplace usa talleres de ejemplo y el instalador Tauri está configurado y empaquetado, pero no se compiló en este entorno porque no están instalados Rust ni el enlazador de MSVC.

## Abrir la aplicación

- **App y backend:** [http://127.0.0.1:8787](http://127.0.0.1:8787)
- **Estudio de nuevos muebles:** [http://127.0.0.1:8787/muebles](http://127.0.0.1:8787/muebles)
- **Marketplace:** [http://127.0.0.1:8787/marketplace](http://127.0.0.1:8787/marketplace)
- **Panel administrativo:** [http://127.0.0.1:8787/admin](http://127.0.0.1:8787/admin)
- **App de escritorio Tauri:** ver [`apps/desktop/README.md`](apps/desktop/README.md) (requiere Rust y `cargo tauri`).

Si el servidor no está corriendo, haz doble clic en [`iniciar-app.cmd`](iniciar-app.cmd). El archivo compila el frontend si hace falta y levanta el backend directamente con Node (sin depender de pnpm), que sirve la app y la API en el puerto `8787`. Si el servidor ya está activo, abre la aplicación en el navegador.

También puedes hacerlo desde una terminal (requiere Node.js 22.5 o superior y pnpm 10 o superior; probado con Node 24):

```bash
pnpm install
pnpm build
pnpm start
```

Los scripts `pnpm build` y `pnpm start` usan `scripts/build-web.mjs` y `scripts/start-app.mjs`, que invocan Vite y tsx directamente con Node para evitar llamadas anidadas a pnpm. Ya existe `iniciar-app.cmd` si prefieres no usar pnpm.

### Credenciales de demostración

| Rol | Correo | Contraseña |
|---|---|---|
| Administrador | `admin@muebles.local` | `admin123` |
| Asesor comercial | `asesor@muebles.local` | `asesor123` |
| Producción | `produccion@muebles.local` | `produccion123` |

La pantalla de login tiene botones para completar estas credenciales. **Son credenciales de demostración:** cámbialas antes de publicar la app.

## Capturas

Configurador público:

![Configurador de clósets](docs/screenshots/configurador-desktop.png)

Panel administrativo, solicitudes y cotizaciones:

![Panel de solicitudes](docs/screenshots/panel-solicitudes.png)

Panel administrativo, pedidos y producción:

![Panel de pedidos](docs/screenshots/panel-pedidos.png)

Cotización pública que ve el cliente:

![Cotización del cliente](docs/screenshots/cotizacion-cliente.png)

Estudio de nuevos muebles (cocina en L, clóset en L, recepción, vitrina, oficina y escritorio):

![Estudio de nuevos muebles](docs/screenshots/estudio-muebles.png)

Configuración ampliada: apertura por puerta, estantes, inclinación, torre de cajones y vista rotada:

![Estudio de nuevos muebles con controles avanzados](docs/screenshots/estudio-muebles-avanzado.png)

Configuración independiente por módulos y agente conectado al estudio:

![Módulos independientes y agente en el estudio de muebles](docs/screenshots/estudio-muebles-modulos.png)

Vista interior del mueble y de los cajones:

![Vista interior del mueble](docs/screenshots/estudio-muebles-interior.png)

Cocina con alacenas configurables, lavaplatos y cajones abiertos con divisiones:

![Cocina con alacenas, lavaplatos y cajones abiertos](docs/screenshots/estudio-muebles-cocina-interior.png)

Fogones empotrados de 6 puestos y campana extractora:

![Cocina con fogones y campana extractora](docs/screenshots/estudio-muebles-campana-fogones.png)

Aparatos empotrados ubicados en el segundo tramo de una cocina en L:

![Cocina en L con aparatos en el segundo tramo](docs/screenshots/estudio-muebles-aparatos-segundo-tramo.png)

Cajones abiertos con divisiones horizontales:

![Cajones con divisiones horizontales](docs/screenshots/estudio-muebles-cajones-horizontales.png)

Mesón en mármol negro Marquina:

![Cocina con mesón en mármol negro](docs/screenshots/estudio-muebles-meson-marmol.png)

Credenciales de notificaciones en el panel:

![Panel de credenciales de notificaciones](docs/screenshots/panel-notificaciones-credenciales.png)

Módulos de estantes combinados con puertas y cajones internos:

![Módulo de estantes con cajones internos](docs/screenshots/estudio-muebles-estantes-puertas-cajones.png)

Marketplace de talleres y comparación de ofertas:

![Marketplace de talleres](docs/screenshots/marketplace.png)

![Comparación de ofertas de talleres](docs/screenshots/marketplace-comparacion.png)

Más capturas en [`docs/screenshots`](docs/screenshots): login, resumen, catálogo, formulario para agregar material, pedido del cliente, portal de taller y vista móvil de la cotización.

## Qué funciona hoy

### Cliente final

- Configurador de clóset lineal con tres sistemas de puerta: **abatible, encastrada y corrediza**.
- Medidas de ancho, alto y fondo con selector de unidad **cm / mm** (cm por defecto); internamente se guardan en milímetros.
- Tableros de **4, 15, 18 y 36 mm**: 4 mm para fondos, 15 y 18 mm para cuerpo o frente, 36 mm para frentes. El motor calcula el despiece con el espesor real del material seleccionado.
- Distribución interior por módulos; materiales; acabados y jaladera.
- Vista 3D interactiva con órbita, zoom y modo “Ver interior”.
- **Asistente conversacional local**: interpreta medidas, tipo y número de puertas, módulos y materiales, y aplica los cambios al configurador. No calcula precios por su cuenta.
- **Láminas y despiece**: nesting por material sobre láminas de 2440 × 1830 mm, número de láminas, utilización y alerta de piezas sobredimensionadas.
- Precio estimado visible en **COP**, con IVA del 19 %, desglose de materiales, herrajes y servicios.
- Solicitud de cotización que se envía al backend y queda registrada para el negocio.
- Página pública de cotización con enlace seguro: detalle, PDF, aceptar o rechazar.
- Al aceptar, se crea el pedido y el cliente recibe un enlace de seguimiento.
- Página pública de seguimiento con avance por etapas y descarga de la cotización en PDF.
- **Estudio de nuevos muebles** en `/muebles`: clóset en L, cocina lineal, cocina en L, mueble de recepción, vitrina, mueble de oficina y escritorio. Cada tipología tiene parámetros propios, vista isométrica **con rotación**, precio estimado, láminas, piezas y despiece, y permite solicitar cotización.
- **Configuración independiente por módulo:** cada módulo elige entre **estantes abiertos**, **cajones**, **puerta(s)**, **lavaplatos** o **fogones empotrados**, y puede combinar estantes con puertas y cajones internos. Para cada módulo se define cuántos estantes lleva, su inclinación, cuántos cajones, su alto y sus divisiones internas; en los módulos con puerta se define cuántas puertas lleva y la apertura de cada una (bisagra izquierda, derecha o hacia arriba). El sistema de puertas (abatible, encastrada o corrediza) se aplica al mueble.
- **Módulos combinables:** un módulo de **estantes** también puede llevar **puertas** (0, 1 o 2, con su bisagra) y **cajones internos** en la parte inferior, debajo de los estantes. Un módulo de **puerta(s)** también admite cajones internos. El sistema calcula el alto interior disponible, muestra cuántas puertas y cajones internos caben según los estantes actuales, deshabilita la opción cuando no cabe y avisa; el despiece, los herrajes y el precio incluyen la combinación. Los cajones internos usan las mismas opciones de alto, divisiones y orientación (columnas o filas). En alacenas también se puede combinar estantes con puertas y cajones internos.
- **Fogones empotrados:** se colocan en un módulo bajo de la cocina, con **4, 5 o 6 puestos**, ancho y fondo configurables (el ancho se ajusta automáticamente a 60, 75 o 90 cm al cambiar los puestos, y se puede modificar). La vista dibuja la placa y cada quemador; el presupuesto agrega `ACC-FOGONES-4`, `ACC-FOGONES-5` o `ACC-FOGONES-6` como precio de referencia. El agente entiende “Módulo 2 con fogones de 5 puestos”.
- **Campana extractora:** se configura una alacena como **Campana extractora**; se dibujan la campana y su ducto hasta la parte superior, y se descuenta el mueble de alacena en ese módulo. El ducto se calcula desde la base de la campana hasta la parte superior y se presupuesta por metro lineal con `ACC-DUCTO-CAMPANA`; la campana se agrega con `ACC-CAMPANA`. En cocinas en L la campana se ubica en el tramo elegido para los aparatos.
- **Huecos del mesón descontados:** las cubiertas se dividen en piezas rectangulares alrededor del lavaplatos y de los fogones. El despiece, el anidamiento y el CNC ya no incluyen material dentro de los huecos; la vista también deja de dibujar mesón en esa zona.
- **Mesón en mármol:** las cocinas traen por defecto **mármol blanco Carrara** y permiten cambiar el mesón a **mármol negro Marquina** o a otros materiales de uso mesón del catálogo. El mármol se cotiza como material propio por m², sin canto PVC, y el despiece lo muestra con su material y espesor. El agente entiende “Usa mesón en mármol negro”. En el panel se pueden crear nuevos materiales con uso **Mesón** (espesor 40 mm).
- **Aparatos en L:** en una cocina en L se elige si el grupo de aparatos (lavaplatos, fogones y campana) va en el **tramo principal** o en el **segundo tramo**. El tramo que no los recibe convierte esos módulos en muebles con puerta. El agente entiende “Módulo 2 con fogones de 5 puestos en el segundo tramo”.
- **Divisiones internas de cajones con orientación:** además de la cantidad, se elige **Columnas** (divisiones verticales, a lo ancho del cajón) o **Filas** (divisiones horizontales, a lo largo del cajón). El despiece y la vista interior muestran la orientación elegida.
- **Alacenas configurables:** en cocinas se puede definir cuántas alacenas hay (0 a 6), su alto y profundidad, y configurar cada alacena por separado con puertas (1 o 2 y su apertura) o estantes abiertos, incluyendo número de estantes e inclinación. La vista isométrica dibuja las alacenas con la misma lógica de módulos.
- **Módulo de lavaplatos:** se puede convertir cualquier módulo bajo de la cocina en **Lavaplatos**, con o sin puertas, y ajustar el ancho y fondo del espacio del lavaplatos. El mueble muestra el lavaplatos con su grifería en la vista, agrega el herraje de referencia `ACC-LAVAPLATOS` al presupuesto y conserva el espacio libre para instalarlo. En diseños en L el lavaplatos se ubica en el tramo elegido para los aparatos.
- **Vista isométrica interactiva:** en el estudio de nuevos muebles la rueda del mouse acerca o aleja la vista, arrastrar con el mouse la mueve arriba, abajo, izquierda y derecha, y doble clic la restablece. También hay botones **−**, **+** y **Restablecer**, y con el teclado se puede usar `+`, `-`, flechas, `0` o `Inicio`. El zoom y el desplazamiento se conservan al cambiar de rotación o de vista interior.
- **Vista interior:** el botón **Ver interior** oculta puertas, vidrios y frentes de cajón para mostrar los estantes y el interior de los cajones. Los cajones se muestran abiertos, con sus laterales, bases, fondos y divisiones internas resaltadas. La vista isométrica también se puede rotar de 0° a 360° y cambiar el lado del tramo en L.
- **Mueble de recepción configurable:** ahora usa módulos interiores y permite combinar estantes abiertos, cajones con divisiones y puertas con bisagras, bajo su cubierta.
- **Agente conectado al estudio de nuevos muebles:** entiende instrucciones como “Módulo 1 con 3 estantes inclinados 15°, módulo 2 con cajones y módulo 3 con puerta bisagra izquierda” y actualiza los módulos. Sigue siendo un asistente local determinista, sin LLM externo ni cálculo de precios.
- **Marketplace** en `/marketplace`: publica una solicitud para varios talleres, obtén enlaces privados de invitación, cada taller envía su oferta (precio, plazo, garantía, instalación y notas) y el cliente compara y elige en `/marketplace/solicitud/<token>`.
- **Portal de taller** en `/taller/<token>`: el taller invitado ve la solicitud y registra o actualiza su oferta sin crear cuenta todavía.

### Panel administrativo

- Login con sesiones y roles: administrador, asesor comercial y producción.
- Resumen con indicadores y solicitudes/pedidos recientes.
- Solicitudes: listado, detalle del diseño, datos del cliente y estimado inicial.
- Cotizaciones: creación de borrador con descuento, validez, tiempo de entrega y notas; envío al cliente; enlace público; descarga en PDF.
- **Edición avanzada de cotizaciones**: en borrador se pueden agregar ítems personalizados y quitar ítems; el total se recalcula. Desde una cotización enviada, vista, rechazada o vencida se puede **crear una revisión** (nueva versión en borrador); la anterior queda como reemplazada cuando corresponde.
- Pedidos: detalle, avance por etapas y actualización de producción.
- **Documentos de producción por pedido**: ficha técnica PDF, lista de corte CSV, nesting PDF y G-code CNC básico de contornos.
- Catálogo: consulta de materiales, herrajes, servicios y reglas de precio vigentes.
- **Agregar materiales**: el administrador crea un tablero con uso (cuerpo, frente o fondo), espesor (4, 15, 18 o 36 mm), color, costo y precio.
- **Agregar herrajes**: se crea un herraje general o una jaladera. Las jaladeras nuevas aparecen en el selector de jaladera del configurador.
- **Editar ítems existentes**: nombre, costo, precio de venta y color de materiales.
- **Editar reglas de precio**: IVA, desperdicio de tableros, desperdicio de cantos, validez de cotización y descuento máximo del asesor. Aplican a nuevas cotizaciones.
- **Notificaciones**: historial de envíos por correo, WhatsApp y Telegram con estado; se disparan al enviar cotización, confirmar pedido y actualizar producción. En **Notificaciones → Credenciales de envío** se guardan las credenciales reales de Resend, WhatsApp Cloud API y Telegram, se enmascaran los secretos y se puede enviar una prueba a los avisos internos. Ver [docs/notificaciones-credenciales.md](docs/notificaciones-credenciales.md).
- Los ítems agregados o editados se guardan en la base de datos y el configurador los usa al recargar la página; el backend recalcula las cotizaciones con ese catálogo.
- Permisos: el asesor no puede actualizar producción; producción no accede a solicitudes ni a costos; el catálogo solo lo ven administrador y asesor.
- Auditoría de acciones importantes en la base de datos.

### Backend

- API HTTP con Express.
- Base de datos SQLite local (`node:sqlite`) con tablas para tenants, usuarios, clientes, diseños, versiones, solicitudes, cotizaciones, ítems, pedidos, etapas, catálogo, reglas, sesiones y auditoría.
- Contraseñas con `scrypt` y sesiones con token aleatorio.
- Recálculo autoritativo del precio en el servidor: no confía en los totales que envía el navegador.
- Generación de PDF de cotización con PDFKit, ficha técnica PDF, nesting PDF, lista de corte CSV y G-code CNC básico.
- **Motor de nesting** propio en el núcleo: MaxRects por material, láminas de 2440 × 1830 mm, utilización y detección de piezas que no caben.
- **Agente local determinista** (`/api/agent/interpret`): reglas en español para convertir mensajes en cambios del diseño. No usa un LLM externo ni inventa precios.
- **Notificaciones** con registro en base de datos y proveedores configurables desde el panel administrativo o por variables de entorno. Las credenciales guardadas en el panel tienen prioridad; sin credenciales no se llama a ningún servicio externo y los intentos quedan como “Sin configurar”.
- **Escritorio Tauri con backend empaquetado:** `prepare-backend.mjs` empaqueta API + frontend + runtime de Node en `src-tauri/backend`; el instalador lo inicia y detiene automáticamente y guarda la base en la carpeta de datos de la app.
- **Motor de muebles paramétricos** en el núcleo: tipologías, despiece, herrajes, precio, nesting y cajas de render isométrico.
- **API de marketplace:** talleres, solicitudes, invitaciones con token, ofertas, selección de taller y comparación.
- Servicio del frontend compilado y de rutas SPA.
- Datos iniciales: tenant, usuarios de demostración, catálogo, reglas de precio y cuatro talleres de ejemplo del marketplace.

## Flujo completo

1. El cliente configura su clóset y pulsa **Solicitar cotización**.
2. El backend recalcula el diseño, crea cliente, diseño, versión inmutable y solicitud, y devuelve un código `SOL-...`.
3. El asesor o administrador entra al panel, abre la solicitud y genera una cotización en borrador.
4. El asesor envía la cotización: se genera un enlace público `/cotizacion/<token>` y un PDF.
5. El cliente abre el enlace, descarga el PDF y acepta o rechaza.
6. Si acepta, se crea el pedido `PED-...`, se genera un enlace `/pedido/<token>` y se crean las ocho etapas de producción.
7. Producción actualiza las etapas; el pedido pasa a “En producción” y, cuando todas terminan, a “Entregado”.
8. El cliente consulta el avance desde su enlace de seguimiento.

El script [`apps/api/scripts/smoke.mjs`](apps/api/scripts/smoke.mjs) recorre automáticamente este flujo completo por API, incluida la descarga del PDF y la verificación de permisos.

## Estructura del código

```text
muebles-a-medida/
  README.md
  iniciar-app.cmd
  package.json
  pnpm-workspace.yaml
  docs/
    mvp-fase-1.md
    catalogo-base.md
    screenshots/
  packages/
    core/
      src/
        catalog.ts        # materiales, herrajes, servicios, reglas de precio
        engine.ts         # piezas, herrajes, materiales y precio
        types.ts          # tipos del dominio
        nesting.ts        # MaxRects, láminas y ubicación de piezas
        products.ts       # nuevos muebles paramétricos (L, cocina, vitrina, escritorio…)
        engine.test.ts    # 36 pruebas del núcleo
  apps/
    api/
      src/
        db.ts             # esquema SQLite y datos iniciales
        catalogService.ts # lectura del catálogo de la base y carga al motor
        auth.ts           # login, sesiones y permisos
        quotePdf.ts       # generación del PDF de cotización
        technicalDocs.ts  # ficha técnica PDF, CSV, nesting PDF y G-code CNC
        agent.ts          # intérprete conversacional local
        notifications.ts  # outbox y proveedores de correo, WhatsApp y Telegram
        security.ts       # hash de contraseñas y tokens
        server.ts         # API HTTP y servicio del frontend
      scripts/
        smoke.mjs         # prueba de flujo completo por API
      data/
        muebles.db        # base local (se crea al iniciar; no está en git)
    web/
      src/
        Root.tsx          # enrutamiento por ruta del navegador
        App.tsx           # configurador público
        api.ts            # cliente HTTP y tipos de la API
        components/       # escena 3D, vista isométrica de productos y modal de solicitud
        pages/            # estudio de muebles, marketplace, comparación, portal de taller, cotización y pedido
        admin/            # login, panel, solicitudes, pedidos, catálogo y notificaciones
        utils/            # formato, etiquetas y resúmenes de diseño
        styles.css
        styles-pages.css
    desktop/
      package.json
      README.md
      scripts/
        prepare-backend.mjs # empaqueta backend + frontend + Node para el instalador
        start-backend.mjs   # inicia el backend local para Tauri en desarrollo
        make-icons.py       # genera los iconos de la app
      src-tauri/
        Cargo.toml
        tauri.conf.json
        capabilities/default.json
        src/main.rs         # lanza y detiene el backend empaquetado
        icons/
        backend/            # salida generada: server.mjs, public/, runtime/node.exe (no está en git)
      ui/index.html         # pantalla de arranque de la app compilada
```

## Comandos

| Comando | Qué hace |
|---|---|
| `pnpm build` | Compila el frontend en `apps/web/dist`. |
| `pnpm start` | Inicia el backend y sirve la app compilada en `http://127.0.0.1:8787`. |
| `pnpm dev:api` | Inicia solo el backend con recarga (`tsx watch`) en el puerto `8787`. |
| `pnpm dev` | Inicia Vite en `http://127.0.0.1:5173` con proxy `/api` hacia el backend. Para desarrollo, usa dos terminales: `pnpm dev:api` y `pnpm dev`. |
| `pnpm test` | Ejecuta las 36 pruebas del núcleo. |
| `pnpm typecheck` | Revisa tipos de todos los paquetes. |
| `pnpm smoke` | Ejecuta el flujo completo contra un backend ya encendido. |
| `pnpm desktop:dev` | Inicia backend + app de escritorio Tauri en desarrollo (requiere Rust y `cargo tauri`). |
| `pnpm desktop:prepare` | Empaqueta backend, frontend y runtime de Node en `apps/desktop/src-tauri/backend` sin compilar Rust. |
| `pnpm desktop:build` | Genera el instalador de escritorio con Tauri (requiere Rust). |

## Datos y configuración

- La base local está en `apps/api/data/muebles.db`. Para empezar con una base limpia, detén el servidor, borra ese archivo y vuelve a iniciar.
- La base actual incluye solicitudes, cotizaciones y pedidos de prueba generados por las verificaciones del proyecto.
- Variables de entorno opcionales:
  - `PORT` (por defecto `8787`), `HOST` (por defecto `127.0.0.1`), `DATABASE_PATH`.
  - `BUSINESS_NAME`, `BUSINESS_PHONE`, `BUSINESS_EMAIL`, `BUSINESS_CITY`, `BUSINESS_ADDRESS`.
  - `DEMO_ADMIN_PASSWORD`, `DEMO_ADVISOR_PASSWORD`, `DEMO_PRODUCTION_PASSWORD` (se aplican al crear la base por primera vez).
  - `APP_BASE_URL` (por defecto `http://127.0.0.1:8787`) para armar los enlaces que se envían en las notificaciones.
- **Notificaciones opcionales (sin credenciales no se envía nada):** se configuran en **Panel administrativo → Notificaciones → Credenciales de envío** o, como respaldo, con variables de entorno (ver `.env.example`):
  - Telegram: `TELEGRAM_BOT_TOKEN`, `TELEGRAM_CHAT_ID`.
  - Correo con Resend: `RESEND_API_KEY`, `EMAIL_FROM`, `NOTIFY_EMAIL_TO` (copia interna opcional).
  - WhatsApp Cloud API: `WHATSAPP_ACCESS_TOKEN`, `WHATSAPP_PHONE_NUMBER_ID`, `WHATSAPP_API_VERSION` (por defecto `v21.0`), `WHATSAPP_DEFAULT_COUNTRY_CODE` (por ejemplo `57` para prefijar celulares de 10 dígitos), `NOTIFY_WHATSAPP_TO` (copia interna opcional).
  - Las credenciales guardadas en el panel tienen prioridad sobre las variables de entorno. El historial de intentos y la prueba de envío a canales internos están en **Panel administrativo → Notificaciones**.
  - Guía de proveedores, seguridad y alcance: [docs/notificaciones-credenciales.md](docs/notificaciones-credenciales.md).

## Lo que falta todavía

- **Generar el instalador Tauri** en un equipo con Rust, Tauri CLI v2, C++ Build Tools y WebView2, o mediante el flujo `.github/workflows/desktop-installer.yml`. El backend y el frontend ya quedan empaquetados; en este entorno no hay `cargo`/`rustc` ni enlazador MSVC, por lo que el `.exe`/`.msi` no se compiló aquí. Instrucciones para GitHub Actions en [`docs/instalador-github-actions.md`](docs/instalador-github-actions.md) y para compilación local en [`apps/desktop/README.md`](apps/desktop/README.md).
- **Marketplace con talleres reales:** el flujo completo ya funciona, pero el directorio usa cuatro talleres de ejemplo. Faltan alta de talleres, cuentas y marca propia, suscripciones, verificación y comisión.
- Activación multi-taller real: onboarding, aislamiento de datos por taller, marca propia y suscripciones.
- Agente con LLM externo y memoria de conversación. El actual es un intérprete local determinista, sin costo de API y sin inventar precios.
- Editar cantidades o precios de ítems ya agregados a una cotización (hoy se pueden agregar y quitar ítems).
- Inclinación individual por cada estante: hoy se define por módulo y todos los estantes de ese módulo comparten el ángulo. Falta inclinar cada estante de forma independiente.
- Agente con LLM externo y memoria: el actual es local/determinista y está conectado a los dos configuradores (clósets y estudio de muebles), pero no conversa con el marketplace ni con el panel administrativo.
- La apertura hacia arriba usa una bisagra elevable genérica en el catálogo (`HER-BIS-UP`); falta validar el herraje comercial real y su capacidad de carga.
- Cocinas y muebles más avanzados: horno, nevera, iluminación de alacena, herrajes especiales, puertas de vidrio con perfiles y mecanismos de elevación.
- El **lavaplatos**, los **fogones empotrados** y la **campana** se dibujan y se agregan al presupuesto con precios de referencia. Los huecos del mesón ya se descuentan del despiece, del anidamiento y del CNC cortando la cubierta en piezas alrededor de cada hueco; si el taller necesita una sola lámina con el contorno del hueco (por ejemplo, en piedra), ese plano específico sigue pendiente. Las conexiones reales de agua, gas y extracción no se calculan.
- La **extracción de la campana** se presupuesta por longitud de ducto (`ACC-DUCTO-CAMPANA`), pero no se dimensiona la capacidad de succión ni se valida la ruta real del ducto en obra.
- En diseños en L, la configuración de módulos y alacenas se comparte entre ambos tramos; el grupo de aparatos se ubica en el tramo principal o en el segundo, pero no se pueden poner aparatos independientes en ambos tramos a la vez.
- Configurar y validar las cuentas reales de correo, WhatsApp y Telegram. El código de envío y el historial ya están implementados; sin credenciales los intentos quedan como “Sin configurar”.
- Validar el G-code CNC con cada máquina y taller: es un contorno básico sin compensación de herramienta, taladros, puentes ni kerf. El nesting tampoco considera sentido de veta ni kerf.
- Migración de SQLite a PostgreSQL para producción, HTTPS, recuperación de contraseña y endurecimiento de seguridad.
- Más tipologías: baños, puertas de habitación, estanterías, centros de entretenimiento y clósets con accesorios especiales.

## Documentos de producto

- [MVP Fase 1](docs/mvp-fase-1.md): alcance, roles, flujo de cotización, modelo de datos y arquitectura.
- [Catálogo base y reglas de precio](docs/catalogo-base.md): materiales, herrajes, servicios y precios base de trabajo.

## Advertencias

- Prototipo local, no listo para producción: usa SQLite, credenciales de demostración y no tiene HTTPS, recuperación de contraseña ni límites de intentos.
- Los precios del catálogo son valores base de trabajo en COP antes de IVA; deben validarse con proveedores reales.
- El motor de cálculo usa el catálogo y las reglas de precio guardados en la base de datos; al agregar o editar ítems desde el panel, hay que recargar el configurador para ver los cambios.
- El nesting usa láminas de 2440 × 1830 mm y no considera sentido de veta ni kerf. Las piezas que superan la lámina se reportan como sobredimensionadas.
- El G-code CNC es un contorno básico de referencia; no está listo para enviar a una máquina sin validación del taller.
- Las notificaciones reales requieren credenciales y cuentas configuradas en los proveedores. El panel ya permite guardar y enmascarar credenciales de Resend, WhatsApp Cloud API y Telegram, y enviar una prueba a los avisos internos; sin credenciales válidas los intentos quedan como “Sin configurar”. El envío real no se pudo comprobar en este entorno.
- Las credenciales de notificaciones guardadas en el panel se almacenan en la base SQLite local sin cifrado en reposo; protege la carpeta de datos del backend y usa variables de entorno o un gestor de secretos en producción. WhatsApp usa mensajes de texto dentro de la ventana de 24 horas; fuera de ella se requiere una plantilla aprobada, que todavía no envía este emisor.
- El **marketplace** usa talleres de ejemplo (`is_demo = 1`) y no procesa pagos. La comparación y la elección de taller son funcionales, pero la vinculación real de talleres, suscripciones y comisiones sigue pendiente.
- El **estudio de nuevos muebles** genera una vista isométrica de referencia con cajas y un despiece paramétrico; no sustituye un diseño de taller con plano de fabricación, herrajes especiales o validación de instalación.
- En los nuevos muebles, la configuración de estantes, cajones y puertas es independiente por módulo. La inclinación se aplica por módulo (todos los estantes del módulo comparten el ángulo); la inclinación individual por estante está pendiente.
- Las alacenas ya se configuran por módulo, y el lavaplatos, los fogones y la campana se dibujan y presupuestan como referencia. Los huecos del mesón se descuentan del despiece y del CNC cortando la cubierta en piezas alrededor de los huecos; el plano de una sola lámina con el contorno del hueco (piedra) y el cálculo de las conexiones de agua, gas y extracción siguen pendientes.
- El punto verde de la vista isométrica indica el lado de bisagra y la flecha la apertura hacia arriba; en el tramo en L la orientación visual de esos marcadores es aproximada.
- La **app de escritorio Tauri** ya tiene el backend y el runtime de Node empaquetados (`apps/desktop/src-tauri/backend`): al compilar el instalador, la app inicia y detiene el backend por sí misma y guarda la base en su carpeta de datos. El instalador `.exe`/`.msi` no se generó en este entorno porque faltan Rust, Cargo y MSVC; debe compilarse con los prerequisitos o con GitHub Actions.
