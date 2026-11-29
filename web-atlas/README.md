# Atlas del mundo de Global

La plantilla `global-atlas-world` funciona con MyAAC 1.9.7. Conserva sus páginas de registro, sesión, descargas, noticias, rankings, rates y reglas. El mapa y la guía usan dos vistas de la plantilla bajo la ruta de noticias existente para que funcionen con el enrutador local y con las URL amigables de MyAAC.

## Vista previa local

Desde la raíz del repositorio, con la instalación local de MyAAC configurada:

```powershell
./web-atlas/preview.ps1
```

Abre `http://127.0.0.1:8096/`. El comando usa PHP del PATH o del MyAAC que escucha en el puerto 8080. Puedes indicar `-PhpPath` y `-Port`. La vista abre una copia temporal con la misma base de datos de MyAAC. La selección de plantilla solo aplica a esa copia. Ctrl+C cierra la vista previa.

## Idiomas

El portal abre en inglés y el selector con banderas guarda el idioma en una cookie. Los catálogos de `templates/global-atlas-world/locale/` cubren la plantilla, los controles del mapa, las páginas de MyAAC y el lanzador web. Para traducir una nueva noticia o un aviso, añade cada par de textos español-inglés a `locale/content.json`. Los nombres propios de personajes, ciudades y criaturas conservan su forma original.

## Emblema de Global 8.60

El emblema `templates/global-atlas-world/assets/global-860-crest.webp` se generó con el modo integrado de ImageGen. La web compone el nombre y la versión como texto para que sigan legibles en el encabezado móvil.

> Create a single original pixel-art heraldic icon for the brand Global 8.60, a classic medieval online RPG website. The emblem is a broad moss-green heater shield bearing a simple gray stone gate with two crenellated towers and a glowing amber arched doorway. Thick stepped antique-gold edging, tiny bronze corner rivets, a dark charcoal edge, restrained 12-color palette. Look like a hand-pixelled 32-by-32 inventory sprite from a 2000s PC fantasy RPG. Use chunky square pixels, hard stair-step edges, stepped planar shadows, and a strong recognizable silhouette at 32 CSS pixels. Single emblem perfectly centered and fills nearly the entire square canvas with a small even transparent margin. True transparent background throughout outside the icon. No letters, text, numbers, banner, gradients, glow outside the emblem, scene, mockup, or copyrighted game marks.

## Astra en el navegador

El botón **Abrir Astra** en **Cómo jugar** abre el cliente 8.60 compilado a WebAssembly. El paquete de inicio abre la pantalla de acceso. Los sprites de Global y los fondos del mapa del Battle Pass se preparan en segundo plano antes de entrar al mundo. El navegador verifica y puede guardar ambos paquetes para las próximas partidas. El cliente abre en una pantalla completa de la misma web para que WebAssembly use aislamiento de origen.

El paquete se genera con Emscripten 6.0.8 y `AstraClient-main/browser/build-wasm.ps1`. Si las dependencias antiguas rechazan CMake 4, configura con `-DCMAKE_POLICY_VERSION_MINIMUM=3.5` en `emcmake cmake`. Usa el directorio `dist` auditado que produce ese build.

Para reducir la transferencia, genera Brotli y gzip en la copia que vas a servir, a partir de los archivos originales de cada compilación auditada. La vista previa elige una variante compatible con el navegador.

```powershell
py -m pip install "aiohttp>=3.12,<4"
node web-atlas/compress_astra.cjs <directorio-dist>
py web-atlas/astra_preview.py <directorio-dist> --origin https://<equipo>.<tailnet>.ts.net:8444
tailscale serve --bg --https=8444 --set-path=/astra/ http://127.0.0.1:8097
```

La vista previa de Astra escucha en loopback. Tailscale Serve añade la ruta privada al portal que ya usa el puerto 8444. Los puentes de sesión y juego aceptan WebSocket binario desde el origen configurado y conectan a los puertos 7471 y 7472 de Global. Si Global se apaga, Astra puede abrir y los puentes devuelven un estado de servicio no disponible. La configuración del cliente de escritorio conserva el mundo de pruebas.

## Generar el mapa base

```powershell
py -m pip install Pillow
py web-atlas/export_map.py
```

El exportador lee `OTMap-ClientID.otbm`, la correspondencia de IDs del mapa, el catálogo `items.otb` y los colores del minimapa de `Tibia.dat`. Genera teselas PNG y un manifiesto con templos de ciudades públicas y descripciones en español. El mapa de Global incluye la región principal y un recuadro en el que se puede buscar Pyre o Dragons Mountain. La opción `--region OESTE NORTE ESTE SUR` cambia la región principal. La carpeta generada `tiles/` queda fuera de Git.

El atlas toma los puntos de Rashid de `OTMap-spawn.xml`. La ficha permite abrir el piso y la casilla configurada. El script de Rashid usa el día de la semana para sus misiones. En los puntos de aparición revisados no hay una condición de día, por lo que la web presenta ubicaciones configuradas sin afirmar en cuál está activo.

## Jugadores y criatura potenciada

El contador pide al protocolo público de TFS la identidad del mundo y el total de jugadores cada 15 segundos. Solo muestra una cifra si Global responde con su identidad esperada. El valor cero se reserva para una respuesta real con cero jugadores.

El observador consulta cada 10 segundos el estado de boost que ofrece el protocolo 8.60 de Global antes de iniciar sesión. La consulta usa la clave pública incluida en Astra y no utiliza una cuenta. Si el protocolo omite la criatura o la configuración del cliente impide la consulta, se usa la selección registrada en el log de esa ejecución de Global. Pasar de día no descarta una criatura que sigue vigente en el juego. La web consulta su API cada 15 segundos. Cuando no hay confirmación en vivo, muestra la última selección de `game_storage` con su fecha UTC.

La ficha muestra el GIF correspondiente de `images/monsters/` de MyAAC. La barra verde indica el aspecto a vida completa de la muestra. Si falta el sprite, la ficha conserva el nombre y el estado de la selección.

## Server Save

La ficha calcula el horario a partir de `data/scripts/globalevents/serversave.lua` y del intervalo de avisos en `config.lua`. La configuración actual de Global empieza a avisar a las 09:55 y programa el guardado con apagado a las 10:00, hora de Ciudad de México. Debajo de la hora, la cuenta regresiva avanza cada segundo mientras haya un horario confirmado. El estado de conexión de Global se indica en la misma ficha.

Si el juego se aloja en otra zona horaria, configura `GLOBAL_ATLAS_SERVER_TIMEZONE` en la web con la zona IANA que usa TFS.

## Capa de avisos

La plantilla consulta su ruta MyAAC de avisos cada 15 segundos. Incluye publicaciones y avisos públicos de los últimos siete días. Un prefijo que coincida con una ciudad del atlas, como `[Carlin]`, ubica la publicación en su marcador. Las publicaciones sin prefijo se muestran como avisos del mundo. Los elementos ocultos se excluyen en la consulta.

El historial toma la última aparición de Dragons Mountain del archivo generado por TFS y la contrasta con el anuncio y el registro de guardado de Global. `GLOBAL_ATLAS_RAID_LOG_DIR` señala la carpeta de los registros de Global. El lanzador de la vista previa reconoce la carpeta local `Server860Stack`. El lector usa `tfs.out.log` y `tfs-restart-AAAAMMDD-HHMMSS.out.log`. La hora mostrada es la del archivo de aparición. Los registros y la respuesta web quedan separados. La respuesta solo incluye el lugar público, el nombre, la fecha y un resumen.

### Ejecución de Dragons Mountain

El observador de la web lee únicamente las líneas nuevas del registro de Global. Usa los mensajes que TFS ya emite y comprueba el puerto de estado configurado en el `config.lua` de Global. El mapa distingue el anuncio de la ejecución, que requiere una línea de intento de aparición. Retira la señal cuando termina el registro, cuando Global se desconecta o cuando caduca la observación. La vigencia de una señal es de hasta ocho segundos desde que se lee el anuncio. Esto no indica cuánto siguen vivas las criaturas después.

```powershell
py web-atlas/watch_raids.py
```

El proceso de la web usa el registro `Server860Stack/tfs.out.log` del lanzador habitual y escribe una instantánea en `Server860Stack/atlas-web/raid-status.json`, fuera de la web. Si el arranque de Global redirige su salida a otro archivo, indica el registro actual con `--log`. El valor de `GLOBAL_ATLAS_RAID_STATE` permite compartir otra ruta de la instantánea entre el observador y PHP. El navegador lee la instantánea aproximadamente cada segundo mientras el mapa está visible. Un historial anterior, un proceso de pruebas en otro puerto o una instantánea antigua no activan el marcador.

`GLOBAL_ATLAS_LIVE_PATH` admite una ruta JSON del mismo origen para sustituir la fuente de avisos públicos. Un servicio operativo sin eventos devuelve una lista vacía.

```json
{
  "source": "live",
  "updatedAt": "<hora UTC ISO 8601 de la lectura>",
  "events": []
}
```

Cada evento admite `type` (`raid` o `notice`), `city` (nombre o ID de ciudad pública, o `null` para un aviso general), `title`, `description` y `endsAt` (fecha UTC ISO 8601). La web descarta eventos vencidos o fuera del catálogo. El servicio puede entregar `raidStatus` y `raidRecords` para mostrar el estado y el historial. Antes de la primera lectura válida se muestra **Demo**. Si falla una lectura posterior, la web conserva las teselas y muestra la hora de la última actualización.

## Elegir la plantilla

Para una instalación que ya tenga MyAAC 1.9.7, copia la plantilla completa con sus teselas generadas a `templates/global-atlas-world/` y selecciona `global-atlas-world` en la configuración de diseño de MyAAC cuando se autorice la publicación. Las vistas nativas usan los assets de compatibilidad de MyAAC, cuya licencia acompaña la plantilla.

## Arte de portada

`assets/fortaleza-del-atlas.webp` se creó con ImageGen, a partir de una panorámica de fantasía medieval para la portada. El encuadre sitúa una ciudad amurallada de piedra en un acantilado boscoso con un puente sobre una garganta brumosa, montañas al fondo y luz ámbar. El lado izquierdo conserva el paisaje oscuro para alojar los botones y el título.

<details>
<summary>Indicación usada en ImageGen</summary>

> Create original concept art for the full-bleed wide hero of a Spanish medieval fantasy MMORPG atlas website. Wide 2.4:1 panoramic cinematic landscape, hand painted realistic oil matte painting with subtle paper grain. On the RIGHT two-thirds, an old weathered fortified stone city on a steep forested cliff, bridge across a misty river gorge, copper roofs, tall mountain ranges in the distance and a warm pale amber sun breaking through clouds at upper right. Tiny scale of architecture emphasizes the vast landscape. Rich muted forest teal, charcoal slate, burnished bronze and golden light, dark overall with striking highlights. On the LEFT third mist-shrouded dark mountain silhouettes and very subdued detail, to leave clear dark negative space for HTML title and buttons added later. Serious grounded high fantasy, timeless, atmospheric, premium painterly environment art. No people in foreground, no text, letters, borders, logos, overlays, icons or watermarks. No reference to any existing game's visuals.

</details>

## Streamers

Cada cuenta de Global puede añadir, cambiar o retirar un enlace por plataforma desde **Streamers**. Los enlaces se muestran de inmediato y los directos confirmados aparecen primero. La web enlaza al reproductor de cada plataforma. Los enlaces y el estado viven en un directorio privado de la web, separado de la base de datos de juego. En Windows se utiliza `%LOCALAPPDATA%/GlobalAtlasWeb/streams`. Puedes definir `GLOBAL_ATLAS_STREAMS_DIR` en los procesos de MyAAC y del lector para usar otro directorio privado.

- **Twitch y Kick.** Define `GLOBAL_ATLAS_TWITCH_CLIENT_ID`, `GLOBAL_ATLAS_TWITCH_CLIENT_SECRET`, `GLOBAL_ATLAS_KICK_CLIENT_ID` y `GLOBAL_ATLAS_KICK_CLIENT_SECRET` en el entorno privado del proceso lector. Son credenciales de las aplicaciones de cada plataforma. Ejecuta `php web-atlas/poll_streams.php --watch` con la misma instalación de PHP y el mismo directorio de datos de la vista. Las consultas se realizan aproximadamente cada minuto. [Twitch Get Streams](https://dev.twitch.tv/docs/api/reference/streams) · [Kick Channels](https://docs.kick.com/apis/channels)
- **Facebook.** Los enlaces a Páginas y vídeos son visibles desde el registro. Para confirmar directos de Páginas aprobadas, define `GLOBAL_ATLAS_FACEBOOK_APP_SECRET`, `GLOBAL_ATLAS_FACEBOOK_VERIFY_TOKEN` y `GLOBAL_ATLAS_FACEBOOK_PAGES` en el proceso PHP. Esta última variable es un objeto JSON que asocia cada nombre de Página con su ID de Meta. Configura la suscripción de Páginas al campo `live_videos` con la URL HTTPS de noticias seguida de `?atlas=facebook-live`. El callback comprueba la firma, la Página y la fecha de cada aviso. Meta necesita poder acceder al callback para completar la suscripción. [Webhooks de Páginas](https://developers.facebook.com/docs/graph-api/webhooks/reference/page/#live_videos)

La etiqueta vuelve a **Estado sin verificar** si caduca el último estado o se pierde la conexión. La vista previa privada permite el inicio de sesión de cuentas existentes y el registro de canales.
