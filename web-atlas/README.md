# Atlas del mundo de Global

La plantilla `global-atlas-world` funciona con MyAAC 1.9.7. Conserva sus páginas de registro, sesión, descargas, noticias, rankings, rates y reglas. El mapa y la guía usan dos vistas de la plantilla bajo la ruta de noticias existente para que funcionen con el enrutador local y con las URL amigables de MyAAC.

## Vista previa local

Desde la raíz del repositorio, con la instalación local de MyAAC configurada:

```powershell
./web-atlas/preview.ps1
```

Abre `http://127.0.0.1:8096/`. El comando usa PHP del PATH o del MyAAC que escucha en el puerto 8080. Puedes indicar `-PhpPath` y `-Port`. La vista abre una copia temporal con la misma base de datos de MyAAC. La selección de plantilla solo aplica a esa copia. Ctrl+C cierra la vista previa.

## Generar el mapa base

```powershell
py -m pip install Pillow
py web-atlas/export_map.py
```

El exportador lee `OTMap-ClientID.otbm`, la correspondencia de IDs del mapa, el catálogo `items.otb` y los colores del minimapa de `Tibia.dat`. Genera teselas PNG y un manifiesto con templos de ciudades públicas y descripciones en español. El exportador se limita a la región principal del mapa y admite otras coordenadas con `--region OESTE NORTE ESTE SUR`. La carpeta generada `tiles/` queda fuera de Git. El OTBM, los catálogos, los spawns, las cuentas y los datos de jugadores permanecen en sus fuentes locales.

## Capa de avisos

Sin servicio configurado, la interfaz muestra **Demo**. La variable del proceso web `GLOBAL_ATLAS_LIVE_PATH` admite una ruta del mismo origen, por ejemplo `/api/avisos-global.json`. Se consulta cada 15 segundos sin recargar la página. El servicio debe responder con `Content-Type: application/json` y una marca de tiempo UTC que confirme que la fuente está actualizada. Un servicio operativo sin eventos devuelve una lista vacía.

```json
{
  "source": "live",
  "updatedAt": "<hora UTC ISO 8601 de la lectura>",
  "events": []
}
```

Cada evento admite `type` (`raid` o `notice`), `city` (nombre o ID de ciudad pública), `title`, `description` y `endsAt` (fecha UTC ISO 8601). El servicio debe limitarse a avisos aptos para publicación. La web ubica cada aviso en el marcador de la ciudad y descarta eventos vencidos o fuera del catálogo. Si falla una lectura después de recibir datos válidos, la web conserva las teselas y muestra la hora de la última actualización. Esta rama no incluye un emisor de eventos desde el juego.

## Elegir la plantilla

Para una instalación que ya tenga MyAAC 1.9.7, copia la plantilla completa con sus teselas generadas a `templates/global-atlas-world/` y selecciona `global-atlas-world` en la configuración de diseño de MyAAC cuando se autorice la publicación. Las vistas nativas usan los assets de compatibilidad de MyAAC, cuya licencia acompaña la plantilla.

## Arte de portada

`assets/fortaleza-del-atlas.webp` se creó con ImageGen, a partir de una panorámica de fantasía medieval para la portada. El encuadre sitúa una ciudad amurallada de piedra en un acantilado boscoso con un puente sobre una garganta brumosa, montañas al fondo y luz ámbar. El lado izquierdo conserva el paisaje oscuro para alojar los botones y el título.

<details>
<summary>Indicación usada en ImageGen</summary>

> Create original concept art for the full-bleed wide hero of a Spanish medieval fantasy MMORPG atlas website. Wide 2.4:1 panoramic cinematic landscape, hand painted realistic oil matte painting with subtle paper grain. On the RIGHT two-thirds, an old weathered fortified stone city on a steep forested cliff, bridge across a misty river gorge, copper roofs, tall mountain ranges in the distance and a warm pale amber sun breaking through clouds at upper right. Tiny scale of architecture emphasizes the vast landscape. Rich muted forest teal, charcoal slate, burnished bronze and golden light, dark overall with striking highlights. On the LEFT third mist-shrouded dark mountain silhouettes and very subdued detail, to leave clear dark negative space for HTML title and buttons added later. Serious grounded high fantasy, timeless, atmospheric, premium painterly environment art. No people in foreground, no text, letters, borders, logos, overlays, icons or watermarks. No reference to any existing game's visuals.

</details>
