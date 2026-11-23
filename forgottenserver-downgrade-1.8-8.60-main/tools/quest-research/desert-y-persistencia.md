# Pruebas de persistencia y Desert Dungeon

Diez exploradores volvieron a intentar el cobro después de un reinicio
del servidor de pruebas. Astra recibió el mensaje de premio ya reclamado
en los diez casos. El CSV conserva el personaje, la coordenada y la
respuesta. Incluye Black Knight, Plate Armor, cuatro cofres de Behemoth,
tres cofres de Demon Helmet y Parchment Room. La marca de Annihilator
también se comprobó en MariaDB para Alkurius Probe.

[Resultados en Astra](resultados/persistencia-quests/clasificacion.csv)

## Desert Dungeon 8.60

La palanca existente es el UID 1912 en `32673,32086,8`. El OTBM contiene
las 13 casillas esperadas para la palanca, los cuatro participantes,
sus altares y sus destinos.

| Vocación | Participante | Altar | Ítem local | Destino |
|---|---|---|---|---|
| Sorcerer | 32677,32089,8 | 32679,32089,8 | Spellbook 648 | 32671,32071,8 |
| Druid | 32669,32089,8 | 32667,32089,8 | Red Apple 3585 | 32673,32071,8 |
| Paladin | 32673,32085,8 | 32673,32083,8 | Crossbow 3349 | 32670,32071,8 |
| Knight | 32673,32093,8 | 32673,32094,8 | Sword 3264 | 32672,32071,8 |

Los cofres UID 9158 y 9159 están en `32668,32069,8` y
`32675,32069,8`. Reutilizan el manejador Mateuz de cofres con contenido
del mapa y premio único por personaje. El primero contiene el ítem 3035
y el segundo una bolsa 2857.

La prueba con LuaJIT comprobó rechazo por nivel, vocación u ofrenda
faltante, traslado de los cuatro participantes y reversión si un
traslado falla. Los scripts nuevos quedan pendientes de cargar en la
instancia de pruebas y verificar con cuatro conexiones reales en Astra.

[Referencia de las cuatro vocaciones y ofrendas](https://tibia.fandom.com/wiki/The_Desert_Dungeon_Quest)
