# The Inquisition: Storkus y palancas del corredor

**Estado:** adaptación estática parcial. No se modificó el OTBM ni se ejecutó esta mecánica en Astra durante esta revisión.

## Alcance histórico

La guía archivada de 8.60 sitúa The Inquisition en 8.20. La misión 3 envía al jugador con Storkus, pide 20 Vampire Dusts y luego la muerte de The Count con entrega de The Ring of the Count. Vampire Hunter también figura desde 8.20 y requiere completar las misiones 1–3 de Inquisition; Storkus acepta los tokens por rangos y concede el Vampire Doll en el rango final. [The Inquisition, guía 8.60](https://tibia-wiki.com/8.60/en/quests/The_Inquisition_Quest) · [Vampire Hunter, guía 8.60](https://tibia-wiki.com/8.60/en/quests/Vampire_Hunter_Quest)

## Portación de las cuatro palancas

Alkurius registra los UIDs 9017–9020 en `actions.xml` y los asigna a los cuatro tramos de pared del corredor en el piso 11. Su script alterna palanca 1945/1946 y transforma las paredes al activarla. En Mateuz la misma interacción quedó en [`inquisition_brother_levers.lua`](../../data/scripts/quests/alkurius/inquisition_brother_levers.lua).

No se copiaron los IDs de servidor de Alkurius. Los pares se cotejaron en el `items.otb` de referencia y con el catálogo OTB de Mateuz:

| Función | ID de servidor en Alkurius | ClientID del mapa / Mateuz |
|---|---:|---:|
| Pared cerrada horizontal | 1524 | 2162 |
| Pared cerrada vertical | 1526 | 2164 |
| Pared abierta horizontal | 1050 | 1295 |
| Pared abierta vertical | 1049 | 1294 |
| Palanca arriba / abajo | 1945 / 1946 | 2772 / 2773 |

El OTBM ClientID contiene los UIDs 9017–9020 en las posiciones del script de referencia. Las filas de pared del mapa están en los IDs cerrados 2162 y 2164, por lo que la mecánica está preparada para abrir y volver a cerrar cada tramo. El OTBM se leyó en modo solo lectura.

### Evidencia de archivos

- Mapa Mateuz revisado: `data/world/OTMap-ClientID.otbm`, SHA-256 `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`.
- `items.otb` Mateuz: SHA-256 `FBBA97522DC39CC927A765C4D7EA916DF29C9F3CF49A652E1402956904F0C45E`.
- `items.otb` Alkurius de referencia: SHA-256 `E7B327DEF56C98CF83F16027EE9477EEFC5027ACB00702DF9B41301C3A56390C`.
- Script Alkurius: `data/actions/scripts/quest/Tibia/inquisition/brotherLever.lua`; sus cuatro UIDs se registran en `data/actions/actions.xml`.
- Script NPC Mateuz existente: [`storkus.lua`](../../data/npc/crystalserver/quests/storkus.lua). El catálogo confirma los IDs 5905 Vampire Dust, 7924 Ring of the Count, 8192 Vampire Lord Token y 8191 Vampire Doll. Esto verifica nombres/IDs estáticamente, no la entrega en juego.
- Se añadió una guarda estática al cobro final: exige 50 tokens, compara la capacidad libre más el peso de los tokens que se van a entregar contra el peso del Vampire Doll, entrega el objeto sin permitir que caiga al suelo y solo entonces marca el rango 6 y el permiso. El catálogo Mateuz registra peso 5 para cada token y 940 para el doll (unidades de centésimas de onza). Si `addItem` rechaza la recompensa después del cobro, el script intenta devolver los tokens. Esto no reemplaza la prueba con inventario lleno/parcial en Astra.

## QA de ejecución

El 11 de diciembre de 2026 no se ejecutó la prueba de Astra. El TFS y Astra abiertos pertenecen al runtime de `BOT TIBIA TESTER`; su OTBM tiene SHA-256 `E28ACA8065B44D8910C9FB20790D2EF5B54590C1AB2CD1985A576967A3DBFC4A`, distinto del mapa Mateuz usado arriba (`FF8A...`). La etiqueta `OTMap-ClientID` por sí sola no identifica la misma revisión del mapa. No se registra PASS de juego hasta cargar una instancia QA con mapa, `items.otb` y datos Mateuz coincidentes.

El auditor local se ejecutó con el RAR de referencia y el OTBM Mateuz: encontró 82 grupos candidatos y 2.382 objetos con AID/UID; los cuatro UID 9017–9020 ahora enlazan literalmente con el script Mateuz en `disparadores.csv`. Una simulación Lua con stubs abrió y cerró 44 posiciones de pared, y LuaJIT pudo compilar ambos archivos Lua. Son comprobaciones estáticas/simuladas; no sustituyen TFS/Astra.

## Pendiente para cerrar las misiones

1. En Astra con el ejecutable Mateuz, el mapa ClientID y el `items.otb` con los hashes anteriores, activar las cuatro palancas, cruzar cada paso y volver a cerrar las paredes.
2. Validar en Storkus: prerequisito de Inquisition, aceptación de 20 Vampire Dusts, progreso del storage, encargo de The Count, consumo único del Ring y continuación con Henricus.
3. Validar Vampire Hunter en orden: token insuficiente no consumido, costes por rango `1, 4, 5, 10, 30, 50`, experiencia, un solo Vampire Doll, permiso `Door`, segundo intento y persistencia al reloguear.
4. Comprobar con capacidad holgada, justa e insuficiente que el cobro final entregue un solo doll y no pierda tokens si no cabe.
5. Recorrer las misiones restantes de The Inquisition. Esta ficha no declara terminadas The Inquisition ni Vampire Hunter.
