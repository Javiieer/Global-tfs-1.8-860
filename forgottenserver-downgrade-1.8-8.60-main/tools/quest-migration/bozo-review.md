# Bozo — What a Foolish Quest (cotejo NPC 8.60)

## Alcance y fuentes

Revisión estática del handler Mateuz `data/npc/crystalserver/quests/bozo.lua`, el candidato Alkuriuis `npc/scripts/Bozo.lua`, el catálogo Mateuz `data/items/items.xml` y la guía histórica [What a Foolish Quest 8.60](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest). La guía contiene 11 misiones. Esta ficha cubre solo el diálogo, las etapas y los handoffs gestionados por Bozo; las acciones de mapa y los NPCs receptores siguen necesitando cotejo individual y prueba.

## Matriz de etapas de Bozo

| Misión | Flujo esperado del NPC | Estado estático |
|---|---|---|
| 01 — First Mission | Inscripción; entrega de White Flower y avance de Questline 1→2 | Presente; entrega verificada contra catálogo Mateuz |
| 02 — That Stinks! | Entrega de vial especial; luego recibe el vial usado | Presente; estados 3→4 |
| 03 — A Piece of Cake | Solicita caja de pasteles; acepta la caja y respeta su temporizador | Presente; etapas 5→6 y vencimiento revisados |
| 04 — Supply Crate | Recibe 18 viales de vino; entrega crate; recibe crate intercambiada | Presente; transición 7→8→9 |
| 05 — Time Watch / Beard | Solicita reloj; confirma reloj y barba; conserva la rama de outfit tras perder la barba | Presente; etapas 10→12; la pérdida se reconoce en `no` |
| 06 — The Queen of Farts | Solicita materiales, produce Whoopee Cushion y verifica su uso en el trono | Presente; etapas 14→18; `WhoopeeCushion` se exige al reportar |
| 07 — For Your Mice Only | Pide asustar a Carina y confirma su storage | Presente; etapas 19→20 |
| 08 — Exploding Cigar | Sulphur, hojas, cigar, reporte a Theodore Loveless y continuación | Presente; etapas 21→25; revisar con Theodore en su ficha enlazada |
| 09 — A Fool's Bargain | Vial para sangre, tinta de quara, inkwell y contrato de Sam | Presente; etapas 26→30; revisar acciones/NPCs enlazados por separado |
| 10 — A Sweet Surprise | Acepta 10 Exploding Cookies, valida 10 entregas antes de avanzar | Presente; etapa 30→31→32; handoffs de destinatarios tienen fichas propias |
| 11 — The Final Foolishness | 5 White Pieces of Cloth, dos entregas de tela/disfraz y susto a Kazzan; Jester Hat y addons | Presente; etapas 33→36; verificar outfits y Kazzan por separado |

La secuencia visible usa `Questline` 1–36; `Mission1`–`Mission11` se actualizan en hitos de cada misión. No se certifica aquí el Quest Log completo ni el recorrido físico de cada etapa. Los ítems principales de diálogos fueron cotejados por nombre en el catálogo Mateuz. La cesta y su acción de la Mission 07 ya tienen ficha estática aparte: [Queen Eloise's cat room](what-a-foolish-queen-cat.md) registra el selector 122 y el OTBM activo de QA; requiere ejecución en Astra. Las acciones del intercambio de crate y el Whoopee Cushion tienen revisiones estáticas aparte: [Xodet's crate](what-a-foolish-crate.md) y [Queen Eloise's throne](what-a-foolish-cushion.md). Los tres handoffs de frasco vacío (Questline 2, 25 y 26) se corrigieron al Mateuz special flask 110 y sus tres objetivos están en [special flask actions](what-a-foolish-flasks.md).

## Corrección de capacidad y reintento

Se corrigió el handler para que los artículos otorgados al aceptar una etapa no avancen el storage si no caben. Para entregas que incluyen un premio, el handler comprueba que los insumos requeridos están presentes, intenta dar el premio con `canDropOnMap=false` y solo después consume los insumos y actualiza los storages. Si no cabe, conserva insumos y etapa para reintentar. La recuperación del Mummy Disguise también registra `LostDisguise` solo después de entregar el objeto.

Esto es revisión de código, no prueba de ejecución. No se usó Astra en esta revisión. Verificar con personaje sin privilegios: inventario/capacidad insuficiente y reintento en las etapas 2, 4, 6, 8, 9, 11; consumo de cada entrega; estados intermedios; las 10 entregas de cookie; outfit/addons, pérdida y reposición del disfraz; persistencia tras relog. Separar fallos de rutas/mapa de fallos del NPC.

## Estado

**Handler Bozo: cotejo estático de sus 11 misiones y corrección de entrega segura; Astra pendiente. La cadena completa no está cerrada** hasta validar acciones y receptores relacionados, secuencia con personaje normal, consumos, recompensas, no repetición y retorno.
