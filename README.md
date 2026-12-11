<p align="center">
  <img src="docs/assets/retro-860.webp" alt="Escudo de Retro 860" width="104" height="104">
</p>

<h1 align="center">⚔ Global TFS 1.8 · Tibia 8.60</h1>

<p align="center">
  Migración histórica de misiones desde Alkuriuis al datapack Mateuz, con el mapa global Client ID y Astra como cliente de QA.
</p>

<p align="center">
  <img alt="Motor" src="https://img.shields.io/badge/Motor-Mateuz%20TFS%201.8-293746?style=for-the-badge">
  <img alt="Versión" src="https://img.shields.io/badge/Protocolo-Tibia%208.60-80552f?style=for-the-badge">
  <img alt="Cliente QA" src="https://img.shields.io/badge/Cliente-Astra-34533d?style=for-the-badge">
  <img alt="Estado" src="https://img.shields.io/badge/Migración-en%20curso-c16b36?style=for-the-badge">
</p>

---

## 🧭 Visión del proyecto

Construir un servidor global clásico con motor y datos de **Mateuz TFS 1.8**, protocolo **8.60** y mapa global convertido a **Client ID**. Alkuriuis es una fuente de pistas para descubrir mecánicas, diálogos, storages y selectores; sus sistemas custom o posteriores a 8.60 no se copian como datapack.

### Principios de compatibilidad

- **Corte histórico:** solo contenido jugable hasta Tibia 8.60. Las expansiones posteriores se registran como fuera de alcance.
- **Mateuz como destino:** cada handler debe usar los objetos, storages, APIs, NPCs y convenciones existentes en este servidor.
- **Mapa como evidencia:** AID, UID, posición, piso, objetos y rutas deben corresponder a la misma revisión del mapa Client ID.
- **Sin falsos positivos:** revisión estática y ejecución en Astra son estados distintos. Una quest no se considera terminada solo porque el script compile o el diálogo parezca correcto.
- **QA normal:** validar con personajes de prueba sin teleports GM ni saltos de etapa; anotar bloqueos y causas con evidencia.

## 🗺️ Mapa del repositorio

| Componente | Ubicación | Contenido |
|---|---|---|
| Servidor Mateuz | [`forgottenserver-downgrade-1.8-8.60-main/`](forgottenserver-downgrade-1.8-8.60-main/) | TFS 1.8, scripts Lua, NPCs, configuración y datos de juego. |
| Cliente de pruebas | [`AstraClient-main/`](AstraClient-main/) | Cliente Astra usado para recorridos QA. |
| Sitio MyAAC | [`MyAAC/`](MyAAC/) | CMS y plantilla web del servidor. |
| Atlas web | [`web-atlas/`](web-atlas/) | Herramientas y datos del atlas del mundo. |
| Recursos del README | [`docs/`](docs/) | Marca e imágenes de documentación. |
| Mapa OTBM | [Repositorio Global TFS 1.8 860 Map](https://github.com/Javiieer/Global-tfs-1.8-860-map) | Repositorio separado del mapa Client ID y sus metadatos relacionados. |

### Documentación operativa

- [Migración de quests NPC: método y alcance](forgottenserver-downgrade-1.8-8.60-main/tools/quest-migration/README.md)
- [Inventario granular de NPCs candidatos](forgottenserver-downgrade-1.8-8.60-main/tools/quest-migration/initial-audit/npc-migration-status.csv)
- [Historial de revisiones por lote](forgottenserver-downgrade-1.8-8.60-main/tools/quest-migration/npc-review-log.md)
- [Auditoría de cobertura de quests 8.60](forgottenserver-downgrade-1.8-8.60-main/tools/quest-audit/Auditoría%20de%20cobertura%208.60.md)
- [Inventario de quests 8.60](forgottenserver-downgrade-1.8-8.60-main/tools/quest-audit/Inventario%20de%20quests%208.60.md)
- [Investigación y resultados QA](forgottenserver-downgrade-1.8-8.60-main/tools/quest-research/README.md)

## 📚 Migración de misiones de NPC

El inventario reproducible contiene **393 scripts candidatos** y **384 etiquetas de NPC** distintas. Esas unidades cuentan archivos/fuentes y nombres, no quests únicas: una misión puede cruzar varios NPCs y un NPC puede tener varios handlers. Los recuentos siguientes se recalculan desde el CSV de estado incluido en este repositorio.

### Cobertura de contrapartes Mateuz

| Tipo de contraparte registrada | Scripts fuente |
|---|---:|
| NPC de quest | 217 |
| NPC de tienda | 125 |
| NPC de servicios | 31 |
| NPC de viaje | 11 |
| Sin contraparte identificada | 6 |
| Contraparte tienda + evento de muerte | 1 |
| Contraparte tienda + helpers de jugador | 1 |
| Clasificación estática especial | 1 |
| **Total** | **393** |

La carpeta donde vive un NPC no determina si tiene una misión. Las ramas de quest también pueden estar dentro de vendedores, guías, transportistas y NPCs de servicio; por eso se revisan antes de descartarlas.

### Estado de revisión del inventario

| Estado resumido | Filas | Lectura correcta |
|---|---:|---|
| Revisión/adaptación estática | 249 | Se cotejó o modificó código; Astra sigue pendiente salvo que exista evidencia explícita enlazada. |
| Revisión/adaptación parcial | 41 | Hay pasos, condiciones, mapa, fuente o comportamiento pendiente. |
| Fuera de alcance 8.60 | 77 | Contenido posterior, custom o sin candidato aplicable; la causa queda en la fila. |
| Sin misión clásica identificada | 19 | La fuente revisada muestra servicio o diálogo, sin mecánica de quest reconocida. |
| Con evidencia Astra reportada | 3 | El estado menciona una aprobación previa; revisar su ficha y evidencia antes de extenderla. |
| Pendiente de clasificación/seguimiento | 4 | Requiere revisión específica antes de asignar una categoría final. |
| **Total** | **393** | Clasificación agrupada a partir del texto del estado de cada fila. |

> **Límite de estos números:** son conteos de filas candidatos, no porcentaje de quests completadas. Una etiqueta de “revisión/adaptación estática” no equivale a prueba funcional ni aprobación humana.

## ✅ Cómo se cierra una misión

Cada ficha debe permitir seguir el comportamiento completo y distinguir lo conocido de lo que falta:

1. **Referencia 8.60:** guía histórica y diálogo original; explicar cualquier diferencia entre fuentes.
2. **Progresión NPC:** palabras clave, topic, orden de respuestas, requisitos y rutas de rechazo/reintento.
3. **Estado del jugador:** storages iniciales/finales, gates, cooldowns y comportamiento tras relog cuando aplique.
4. **Transacciones:** objetos y dinero consumidos, recompensa, capacidad/inventario lleno, duplicados y repetición.
5. **Mapa y sistemas enlazados:** posición, piso, AID/UID, puertas, palancas, teleports, spawns y salida.
6. **Resultado:** adaptar estáticamente, probar en Astra, registrar evidencia y dejar los huecos abiertos hasta resolverlos.

### Vocabulario de estado

- **Adaptada estáticamente:** el código y sus dependencias fueron cotejados; no implica ejecución.
- **Probada en Astra:** registrar personaje, cliente, servidor, mapa, pasos, esperado/observado y captura o log.
- **Parcial:** algunos handoffs están adaptados, pero falta una transición necesaria, mapa, retorno o recompensa.
- **Bloqueada con causa confirmada:** hay evidencia del requisito que impide avanzar; indicar cómo reproducirlo.
- **Sin verificar:** no hay evidencia suficiente. Un timeout o un tile ausente del TSV no prueban un muro ni un bug.
- **No aplica:** explicar por qué la mecánica es custom, posterior a 8.60 o inexistente en la fuente histórica.

## 🔧 Configuración local

1. Parte de `config.lua.dist` y configura la base de datos para el entorno local.
2. Usa el mapa `OTMap-ClientID.otbm` junto con sus XML de spawns/casas y el `.item-ids.tsv` de esa misma revisión.
3. Conserva el `items.otb` correspondiente a Mateuz y configura `mapName = "OTMap-ClientID"` y `npcSystem = "crystal"` según el datapack.
4. Coloca los archivos legítimos del cliente 8.60 en `AstraClient-main/data/things/860`.
5. Mantén credenciales, configuración local, binarios y archivos originales del juego fuera de Git.

## 🤝 Flujo de contribución

1. Elegir un lote pequeño y anotar su referencia y estado previo.
2. Comparar Alkuriuis con el handler Mateuz, la guía histórica 8.60, los items del catálogo y los selectores XML/mapa.
3. Adaptar el comportamiento en Mateuz sin importar NPCs ni sistemas globales de Alkuriuis.
4. Actualizar la ficha, el CSV y el log en el mismo cambio; conservar evidencia y límites.
5. Revisar el diff y los cambios de mapa por separado. Respaldar el OTBM antes de cualquier edición.
6. Hacer push solo del repositorio correspondiente: servidor/código aquí; mapa en su repositorio dedicado.

## 📖 Fuentes históricas y créditos

- [Índice de quests Tibia 8.60](https://tibia-wiki.com/8.60/en/quests)
- [Auditoría de cobertura 8.60](forgottenserver-downgrade-1.8-8.60-main/tools/quest-audit/Auditoría%20de%20cobertura%208.60.md)
- [Criterios detallados de migración NPC](forgottenserver-downgrade-1.8-8.60-main/tools/quest-migration/README.md)

Los componentes, logos, mapas, sprites y otros recursos mantienen sus créditos y licencias originales. Revisa esas licencias antes de redistribuir binarios, assets o datos del juego.
