<p align="center">
  <img src="docs/assets/retro-860.webp" alt="Escudo de Retro 860" width="104" height="104">
</p>

<h1 align="center">Global TFS 1.8 · 8.60</h1>

<p align="center">
  Proyecto clásico de OpenTibia sobre Mateuz TFS 1.8, protocolo 8.60 y cliente Astra.
  <br>
  <strong>Mapa global · quests históricas · QA con evidencia</strong>
</p>

<p align="center">
  <img alt="TFS" src="https://img.shields.io/badge/engine-Mateuz%20TFS%201.8-293746?style=for-the-badge">
  <img alt="Protocolo" src="https://img.shields.io/badge/protocol-8.60-80552f?style=for-the-badge">
  <img alt="QA" src="https://img.shields.io/badge/QA-Astra-34533d?style=for-the-badge">
</p>

---

## ✦ Objetivo

Construir un servidor global clásico con **código y sistemas de Mateuz**, mapa convertido a **Client ID** y compatibilidad **Tibia 8.60**. Alkuriuis se conserva como referencia de investigación para ubicar mecánicas históricas; sus sistemas custom, NPCs y contenido posterior no se importan al servidor.

> **Regla de calidad:** una revisión de código no demuestra que una quest esté completa. Para llamarla verificada debe haber evidencia de sus requisitos, pasos, storages, consumos, recompensa y retorno en una ejecución normal de Astra.

## 🧭 Componentes del proyecto

| Área | Carpeta o referencia | Propósito |
|---|---|---|
| Servidor | [`forgottenserver-downgrade-1.8-8.60-main`](forgottenserver-downgrade-1.8-8.60-main/) | Mateuz TFS 1.8, scripts Lua, datos del servidor y herramientas de auditoría. |
| Cliente | [`AstraClient-main`](AstraClient-main/) | Cliente Astra usado para QA y desarrollo. |
| Mapa | [Global TFS 1.8 860 Map](https://github.com/Javiieer/Global-tfs-1.8-860-map) | Repositorio separado del OTBM Client ID y su tabla lateral de IDs. |
| Auditoría de quests | [`tools/quest-audit`](forgottenserver-downgrade-1.8-8.60-main/tools/quest-audit/README.md) | Inventario, cobertura y pendientes por quest. |
| Investigación y QA | [`tools/quest-research`](forgottenserver-downgrade-1.8-8.60-main/tools/quest-research/README.md) | Recorridos, requisitos y resultados Astra. |
| Migración NPC | [`tools/quest-migration`](forgottenserver-downgrade-1.8-8.60-main/tools/quest-migration/README.md) | Cotejo de NPCs Alkuriuis con los handlers Mateuz. |
| Sistemas clásicos | [`sistemas-clasicos.md`](forgottenserver-downgrade-1.8-8.60-main/tools/quest-research/sistemas-clasicos.md) | Teleports, santuarios y mecanismos compartidos del mundo. |

## 📊 Migración de misiones de NPC

El inventario inicial tiene **393 filas de scripts candidatos**, agrupadas bajo **384 nombres de NPC**. Ninguna de esas cifras representa misiones únicas: un NPC puede tener varios handlers y una misión puede involucrar varios NPCs.

| Categoría del inventario | NPCs | Cómo interpretar el estado |
|---|---:|---|
| Revisión estática registrada | 198 | Código cotejado o adaptado; falta validación funcional cuando no existe evidencia Astra vigente. |
| Parciales / requieren seguimiento | 42 | La ficha identifica pasos, fuentes, requisitos o mecanismos pendientes. |
| Fuera del alcance 8.60 | 75 | Contenido identificado como posterior o ajeno al corte histórico. |
| Rama posterior retirada o filtrada | 26 | Se quitó una rama tardía; el NPC aún puede conservar diálogo o servicio clásico. |
| Sin mecánica clásica de quest identificada | 20 | Servicio o diálogo sin objetivo de misión reconocido en la revisión. |
| Estado pendiente de normalizar | 23 | Hace falta clasificar y revisar la fuente antes de cerrar el caso. |

**Corte del inventario: 5 de diciembre de 2026.** La clasificación y el detalle por NPC están en [`npc-migration-status.csv`](forgottenserver-downgrade-1.8-8.60-main/tools/quest-migration/initial-audit/npc-migration-status.csv) y el historial de lotes en [`npc-review-log.md`](forgottenserver-downgrade-1.8-8.60-main/tools/quest-migration/npc-review-log.md).

### Estados de trabajo

- `adaptada estáticamente`: el código se adaptó a las APIs y estructura de Mateuz; aún no es un aprobado de juego.
- `probada en Astra`: registrar versión del mapa, personaje, pasos y evidencia. Si cambia el mapa, revisar de nuevo los pasos que dependan de él.
- `requiere mapa / fuente / wiki`: falta comprobar la ubicación, los IDs o la referencia histórica.
- `pendiente de revisión humana`: requiere decisión o comprobación que el análisis automático no puede confirmar.
- `no aplica`: incluir la causa, por ejemplo, contenido posterior a 8.60 o ausencia confirmada de mecánica de quest.

## 🛠️ Reglas para contribuir

1. **Mantener la base Mateuz:** adaptar handlers y datos al TFS 1.8 de este proyecto; no trasladar el datapack de Alkuriuis en bloque.
2. **Respetar el corte 8.60:** retirar del alcance mecánicas posteriores y customizaciones de Alkuriuis, conservando monstruos cuando no alteren las misiones clásicas.
3. **Cruzar cada mecanismo:** cotejar guía histórica, NPC, acción/movimiento, AID/UID, storage, objeto y transición real en el mapa Client ID.
4. **Probar con personajes normales:** no usar accesos GM ni completar por teleport una ruta que se quiera certificar.
5. **Documentar evidencia:** guardar esperado, observado, resultado, versión/hash del mapa y referencia de QA. Una casilla ausente del TSV o un timeout no prueban un muro ni un bug.
6. **Mantener separados los repos:** servidor/cliente aquí; mapa OTBM en su repositorio dedicado. Respaldar el mapa antes de editarlo.

## ⚙️ Configuración local

1. Parte de `config.lua.dist` y prepara la base de datos para tu entorno.
2. Coloca el mapa `OTMap-ClientID.otbm` en `data/world` y conserva el `items.otb` de Mateuz.
3. Configura `mapName = "OTMap-ClientID"` y `npcSystem = "crystal"` según el proyecto.
4. Usa junto al mapa sus archivos XML de spawns/casas y la tabla `.item-ids.tsv` correspondiente a esa misma revisión.
5. Coloca los archivos legítimos del cliente 8.60 en `AstraClient-main/data/things/860`.

Credenciales, configuración local, binarios y archivos originales del juego deben permanecer fuera del control de versiones. Sigue las instrucciones de compilación específicas de cada componente.

## 🔎 Documentación de referencia

- [Auditoría de cobertura 8.60](forgottenserver-downgrade-1.8-8.60-main/tools/quest-audit/Auditoría%20de%20cobertura%208.60.md)
- [Inventario de quests 8.60](forgottenserver-downgrade-1.8-8.60-main/tools/quest-audit/Inventario%20de%20quests%208.60.md)
- [Criterios y línea base de migración](forgottenserver-downgrade-1.8-8.60-main/tools/quest-migration/README.md)
- [QA Astra](forgottenserver-downgrade-1.8-8.60-main/tools/quest-research/README.md)
- [Quests de Edron](forgottenserver-downgrade-1.8-8.60-main/tools/quest-research/edron.md)
- [Índice histórico de quests Tibia 8.60](https://tibia-wiki.com/8.60/en/quests)

## 📜 Créditos y licencias

Este repositorio reúne componentes con licencias y créditos propios. Conserva los avisos originales de Mateuz TFS, Astra y cualquier recurso de terceros; revisa sus licencias antes de redistribuir builds, assets o datos del juego.
