# Captain Iglues Treasure Quest · Rookgaard

**Astra PASS**, 25 de noviembre de 2026. Un personaje de grupo 1 del
Tester Bot inició frente a Poison Spider Tower con cuerda y equipo de
prueba. Hizo el recorrido hasta Amber en una sola sesión de Mateuz.

| Paso | Punto de referencia | Resultado |
| --- | --- | --- |
| Entrada | `32058,32091,7` | Entró por el acceso de la torre y cruzó las cuevas. |
| Gas | `32060,32069,9` y `32060,32068,9` | Cruzó en ambos sentidos con pasos adyacentes de Astra. |
| Conexión norte | `32061,32045,10` → `32061,32045,11` | Confirmó el descenso y usó la cuerda para salir del tramo. |
| Tesoro | `32039,32121,13`, UID 64118 | La bolsa contenía dos Salmon, Client ID 3579. El segundo uso rechazó el cobro. |
| Academia | `32102,32182,8` | Regresó a pie, usó `hi → salmon → yes` y Amber enseñó `pixo`. Quedó un salmón en el inventario. |

El primer TSV empezaba en Y 32045 y omitía parte de la conexión al
norte. Se amplió la sonda a `31957,31970,5:32128,32209,13` y el
recorrido se dividió en seis tramos. El autowalk de varios pasos se
desvió al intentar cruzar el gas. Los pasos de una casilla completaron
la ida y la vuelta.

El cofre diario contiguo se probó en la ronda anterior, incluida su
reposición de 12 Salmon y una Stamped Letter. El cofre de quest se
volvió a usar en la misma sesión. Persiste pendiente repetir ese uso
después de reiniciar. [Ronda anterior](rookgaard-ronda-2026-11-25.md)

Ejecución `1cae8d96cfd344f993bddf35598491ec`. Mapa Client ID
`b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`.
TSV `52fe646c0affdd90d9a505b47b6844c5c393af405931f6d8fab2389f24ccfdb5`.
Escenario `captain-iglues.lua` del Tester Bot.

[Guía de Captain Iglues para 8.60](https://tibia-wiki.com/8.60/en/quests/Captain_Iglues_Treasure_Quest)
