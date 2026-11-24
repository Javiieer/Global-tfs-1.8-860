# Quests clásicas por ciudad · Mateuz 8.60

El [inventario general](Inventario%20de%20quests%208.60.md) conserva el estado de cada quest. Aquí se ordena el trabajo por la ciudad desde la que empieza el recorrido. Para cerrar una quest, registrar en el inventario la ruta, el premio o desbloqueo y la prueba en Astra con un personaje normal desde el acceso habitual. Si el premio es único, probar también el segundo intento.

## Rookgaard

| Orden | Quest | Siguiente comprobación |
| --- | --- | --- |
| 1 | Bear Room | Entrar a pie, sacar la llave con el pico, abrir la puerta y verificar los tres cofres. |
| 2 | Katana | Recorrer la tumba a pie, comprobar la llave, la puerta y la salida. |
| 3 | Present | Ir al cofre desde la entrada habitual y volver a la Academia a pie. Probar que Seymour conserva el regalo con inventario lleno y lo cambia por el casco al liberar espacio. |
| 4 | Short Sword | Recorrer a pie el trayecto entre el cuaderno y Amber. Probar que el cuaderno se conserva con inventario lleno y que el siguiente intento entrega la espada. |
| 5 | Studded Legs | Subir Wasp Tower con cuerda desde la entrada de referencia `32000,32139,7`. Probar el cofre UID 64131 (`32005,32139,3`) y el canje con Lee’Delle (`32024,32196,7`), también con inventario lleno. Cotejar en Nexa el aspecto de la planta clásica. |
| 6 | Dragon Corpse | Desde Bear Cave, usar pala en `32166,32216,8`, bajar y usar guadaña en el trigo de `32165,32218,9`. Cruzar el fuego hasta el cuerpo UID 64122 en `32179,32224,9` y volver. En Lua se comprobó la entrega de la bolsa con Copper Shield y Legion Helmet, el reintento sin capacidad y el bloqueo de un segundo cobro exitoso. [Guía 8.60](https://tibia-wiki.com/8.60/en/quests/Dragon_Corpse_Quest) |
| 7 | Captain Iglues Treasure | Desde la torre norte (`32058,32090,7`, referencia), bajar con cuerda y seguir por los gases hasta los esqueletos. Probar el cofre UID 64118 (`32039,32121,13`) con una bolsa de 2 Salmon y repetir para comprobar el bloqueo. El cofre vecino (`32038,32121,13`) tiene 12 Salmon y Stamped Letter en el OTBM. Comprobar su reposición y probar `salmon → yes` con Amber en `32103,32182,8`. [Ruta y cofres](https://tibia.fandom.com/wiki/Captain_Iglues_Treasure_Quest) |
| 8 | Minotaur Hell | Desde el puente de nivel 2, entrar en la cueva principal, descender por las escaleras del este y seguir al norte por el laberinto de lobos hasta Minotaur Hell. Probar en Astra el acceso a la sala final, los UID 64125–64127 y la salida por la escalera. En Lua ya se comprobaron las cantidades de ambas flechas, el reintento con espacio y el cobro independiente de cada cofre. [Guía 8.60](https://tibia-wiki.com/8.60/en/quests/Minotaur_Hell_Quest) |
| 9 | Goblin Temple | Abrir el suelo 593 con pala en `32002,32212,7` y seguir la ruta por el puente con cuerda. La entrada y el piso inferior están cotejados en el OTBM. Los dos cofres superaron pruebas Lua de contenido, reintento y cobro único. Falta probar el recorrido y llevar a Billy la sartén del UID 64124 (`31977,32209,12`). |
| 10 | Small Health Potion | Llevar la sartén de Goblin Temple a Billy (`32040,32205,7`, spawn Mateuz). Probar `hi → pan → yes` con espacio, sin espacio, sin sartén y con una segunda sartén. |
| 11 | Torch | Desde la Academia (`32103,32195,7`, punto de Seymour), bajar al sótano y seguir al norte por dos puertas. Buscar la palanca del muro, pasar otras dos puertas y localizar la caja en la sala de la rata. Verificar entrega de una Torch (2920), capacidad de 5 oz y segundo intento con el mismo personaje. [Guía histórica](https://tibia.gg/en/wiki/torch-quest) |
| 12 | Student Book | Bajar a la Academia y abrir la caja UID 64135 en `32097,32187,8`. Comprobar entrega del libro 7879, reintento al liberar espacio y segundo intento tras cobrar. La caja y el libro ya están en el OTBM local. [Punto histórico](https://www.tibiawiki.com.br/wiki/Discuss%C3%A3o%3AYour_Student_Book_Quest) |
| 13 | Rat | Seymour en `32103,32195,7`: probar `dead rat` y `2 dead rats` con confirmación `yes`. Revisar pago de 2 gp por cadáver fresco (3994), rechazo sin la cantidad pedida o con cadáver descompuesto, y repetición. Tom y Billy ya ofrecen 2 gp vía `trade`. |
| 14 | The Beginning | Inicio en PreRook con nivel 1, 0 EXP, vocación 0 e inventario vacío. Se adaptaron los NPC, cofres de cobro único, leña, pala y cuerda. Validar en Astra el recorrido completo, las dos entregas de EXP, la salida por el puente y el flujo del Oráculo a nivel 8. [Ficha](../quest-research/the-beginning.md) |

Completadas según el inventario: Combat Knife, Doublet, Pick, Rapier y Studded Shield.

Balance de Rookgaard: 5 de 19 completas (26,3 %), 13 con mecánicas adaptadas
o pruebas parciales (68,4 %) y 1 en fase de localización (Torch, 5,3 %).
Sword of Fury se sigue como plan aparte.

Captain Iglues pasó la prueba Lua del UID 64118. El guardado diario de
Mateuz repone el cofre vecino hasta 12 Salmon y una Stamped Letter,
conservando los demás objetos. Si el guardado apaga el proceso, la carga
del OTBM aporta el contenido original. Probar el guardado en la instancia
aislada y confirmar en Astra el diálogo con Amber.

El enrutador de diálogos de Mateuz pasó pruebas Lua con dos jugadores
simulados. Seymour pagó 2 gp por rata fresca, aceptó lotes y rechazó
cadáveres descompuestos. Amber descontó un salmón antes de enseñar
`pixo` y rechazó la entrega sin salmón. Ambos exigen una confirmación
`yes` completa. Falta repetir los diálogos con jugadores en Astra.

Los canjes de Billy (Small Health Potion), Amber (Short Sword) y Seymour
(Present) requieren una confirmación completa con `yes`. El enrutador Lua
pasó pruebas de confirmación parcial rechazada, inventario lleno,
reintento tras liberar espacio, falta del objeto y canje con un segundo
objeto. Pendientes los recorridos y los canjes dentro de Astra.

### Revisiones que requieren intervención en Astra o Nexa

- **Nexa, Torch.** Ubicar la palanca y la sala de la rata antes de
  colocar la caja. El sótano del mapa convertido ya conserva la casilla
  histórica de Student Book y su nueva caja pasó la auditoría de UID.
- **Astra, inicio.** Probar la bienvenida, las flechas, el bloqueo del
  puente y el cambio de residencia al completar las lecciones.
- **Astra, recorrido compartido.** Bear Room y Present pueden probarse desde
  las mismas ruinas. Llevar pico y cuerda, registrar apertura y salida,
  y seguir a la Academia para el canje con Seymour.
- **Astra, dos cadenas.** Recorrer Goblin Temple hasta la sartén y canjearla
  con Billy. Subir Wasp Tower y canjear la flor con Lee’Delle. En ambas
  pruebas llenar el inventario primero y confirmar que el objeto de canje
  se conserva. Liberar espacio y repetir la entrega.
- **Astra, rutas restantes.** Katana, Short Sword, Dragon Corpse,
  Minotaur Hell y Captain Iglues requieren el recorrido a pie con un
  personaje normal. Para Rat, comprobar el pago de una y varias ratas
  y el rechazo de cadáveres descompuestos.

El mapa convertido conserva el cuerpo de Dragon Corpse (UID 64122, `32179,32224,9`) y las tres cajas de Minotaur Hell (UID 64125, 64126 y 64127). Los cuatro UID ya están registrados en el manejador de cobro único de Mateuz. La bolsa del UID 64126 contiene 10 Arrow y 4 Poison Arrow en el OTBM. Queda comprobar el recorrido a pie, el contenido entregado y el segundo intento en Astra. La posición de la torre de Captain Iglues sigue como referencia histórica.

La inspección de `OTMap-ClientID.otbm` bajo y al norte de la Academia (X 32093–32113, Y 32163–32201, Z 8–15) no encontró un nodo de objeto Torch 2920 ni identificadores de quest para esa ruta. El único cofre etiquetado del área fue Rapier (UID 64120). Falta revisar la geometría del sótano en Nexa para identificar la caja y la palanca antes de asignar sus disparadores.

### Acceso a Student Book

La escalera de bajada está en `32096,32190,7` (suelo 566). El
OTBM tiene una escalera norte 1977 debajo, así que el destino calculado
con la regla de Mateuz es `32096,32191,8`. Desde ahí, seguir por
`32097,32191,8`, `32097,32190,8`, `32097,32189,8` y
`32097,32188,8`. Las cuatro casillas tienen suelo y carecen de objetos
encima. La caja queda al norte en `32097,32187,8`. Falta caminar el
recorrido y abrir el cofre con un jugador.

### Orden para el repaso con jugador

1. Con un personaje nuevo, recorrer The Beginning hasta cruzar el puente.
2. Pasar por la Academia para revisar Student Book, el canje de Amber y las ratas de Seymour.
3. Hacer Bear Room y Present en la misma salida. Reservar espacio para los premios y volver a Seymour con la caja.
4. Hacer Goblin Temple y el canje de Billy en una segunda salida. Probar Wasp Tower y Lee’Delle en el sector Premium.
5. Completar las rutas de Katana, Dragon Corpse, Minotaur Hell y Captain Iglues Treasure. Dejar la salida por el Oráculo para el final.

### Salida por Island of Destiny

1. Oráculo de la Academia, `32104,32190,6`. Con nivel 8 o 9 y sin vocación, decir `hi → yes → yes`. Verificar llegada a `32091,32027,7`, residencia en la isla y vocación 0.
2. Entrenadores. Decir `hi → join → yes`. Probar con un personaje por vocación y comprobar que un segundo entrenador rechaza cambiarla.
3. Captain Kurt, `32097,31964,6`. Decir `hi → passage → Thais → yes`. Verificar llegada al puerto y residencia de Thais. Probar rechazo sin vocación, con más de 1.000 gp y al pedir un puerto Premium desde una cuenta gratuita.

| Entrenador | Vocación | Spawn de Mateuz |
| --- | --- | --- |
| Sorcerer Estrella | Sorcerer | `32090,32003,7` |
| Druid Yandur | Druid | `32109,32004,7` |
| Paladin Narai | Paladin | `32111,31991,7` |
| Knight Hykrion | Knight | `32089,31992,7` |

El OTBM contiene el desembarco y los siete puertos. Lua verificó el
flujo con las cuatro vocaciones, el bloqueo por cuenta gratuita, el
límite de oro y el reintento al fallar el traslado. Faltan comprobar en
Astra los recorridos, el equipo de los gremios y los accesos de entrenamiento.
[Anuncio de CipSoft](https://www.tibia.com/news/?id=767&subtopic=newsarchive) · [Captain Kurt](https://www.tibia-wiki.net/wiki/Captain_Kurt)

### Cofres de Island of Destiny

| Gremio | UID | Equipo |
| --- | --- | --- |
| Knight | 61902–61903 | Soldier Helmet, Brass Armor, Brass Legs y Steel Shield, en dos bolsas. |
| Knight | 61904–61906 | Una sola arma en total: Jagged Sword, Daramian Mace o Steel Axe. Los tres cofres existentes sustituyen provisionalmente el diálogo de Weaponmaster, que carece de spawn. |
| Paladin | 61907–61910 | Ranger's Cloak, Ranger Legs, Bow y una bolsa con 100 Arrow y 5 Spear. |
| Sorcerer | 61911–61914 | Mage Hat, Magician's Robe, Spellbook y Wand of Vortex. |
| Druid | 61915–61918 | Mage Hat, Magician's Robe, Spellbook y Snakebite Rod. |

Se identificaron los 17 cofres en el OTBM. La acción exige la vocación
correcta y residencia en la isla. Las pruebas Lua comprobaron el rechazo
de otro gremio, el reintento por falta de espacio y la elección de una sola
arma Knight. Para verificar con jugador, bajar de cada gremio, cobrar el
equipo, reintentar el cofre, equipar el arma y comprobar por separado los
accesos a las cuevas de entrenamiento. [Referencia de equipo](https://www.tibiawiki.com.br/index.php?stableid=97192&title=Isle_of_Destiny)

## Rookgaard · Plan de Sword of Fury

Estado: investigación. El misterio clásico consiste en hacer desaparecer la Spike Sword de la isla y debilitar el fuego que la rodea. Las guías consultadas documentan esa secuencia. La obtención de la espada en 8.60 sigue sin una ruta verificada.

| Punto histórico | Coordenadas de referencia |
| --- | --- |
| Primer disparador, cueva de Poison Spiders | `32066,32068,10` |
| Segundo disparador, Rotworm Hell, camino a Katana | `32179,32160,8` |
| Isla de la espada, costa noroeste | `32101,32085,7` |

Primero, cotejar esos tres puntos en Nexa con el OTB de Mateuz. Identificar la casilla exacta de la espada y los campos de fuego del mapa convertido. Después, probar en una copia del servidor una secuencia con progreso por personaje y un efecto visible para todos. Probar que pisar solo una casilla o pisarlas en orden inverso deja la espada visible, que dos jugadores no mezclan sus pasos y que el reinicio devuelve el estado inicial. Confirmar también que se conservan el letrero y el acceso habitual a Katana.

Si se quiere un final jugable, la propuesta para Mateuz es que las dos casillas revelen una pista en la Academia y que esa pista lleve a un premio de cobro único. El guion, la recompensa y el balance quedan por definir como una extensión propia del servidor.

Fuentes: [secuencia clásica y coordenadas](https://www.tibiawiki.com.br/index.php?stableid=203473&title=Sword_of_Fury), [ubicación de la isla](https://www.tibiawiki.com.br/wiki/Rookgaard), [guía de The Beginning](https://tibia.gg/en/wiki/the-beginning).

## Después de Rookgaard

Tras validar Rookgaard, continuar con Senja como primera localidad pequeña.
Empezar por Alawar’s Vault y comprobar el acceso, la palanca, el paso y la
salida. Retomar Thais, Carlin, Venore, Kazordoon, Ab’Dendriel y Edron en
tandas posteriores.

Para reproducir la caja de Student Book, ejecutar `python tools/quest-audit/apply_student_book.py` desde el directorio del servidor. El parche verifica el SHA-256 del mapa convertido, guarda una copia `.student-book.bak` y reconoce el mapa que ya está actualizado. En un mapa editado en Nexa, colocar manualmente la caja 2473 con UID 64135 y el libro 7879 en `32097,32187,8`, después de verificar que el UID esté libre.
