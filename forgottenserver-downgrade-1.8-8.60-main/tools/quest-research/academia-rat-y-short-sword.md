# Rat Quest y Short Sword Quest · Rookgaard 8.60

Pruebas del 25 de noviembre de 2026 con Astra, una instancia aislada de Mateuz TFS 1.8, el mapa ClientID y el `items.otb` del proyecto. Los personajes eran de grupo 1 y sin vocación.

[Registro de Astra y TFS](resultados/academia-rat-y-short-sword/evidencia.txt)

## Rat Quest

El personaje empezó en `32096,32191,7`, bajó por la escalera de la Academia y abrió la palanca del pasillo de Torch en `32094,32170,8`. Cazó una rata y movió su cadáver fresco (`3994`) a la mochila desde `32096,32165,8`. Regresó a pie hasta Seymour, que aparece en `32103,32195,7`. Desde `32103,32196,7` usó `hi → student → dead rat → yes`. Astra confirmó que el cadáver salió del inventario y entraron 2 Gold Coins.

| Caso | Resultado en Astra |
| --- | --- |
| Pedir el pago de 3 ratas con 2 frescas y 1 descompuesta | Seymour rechazó el lote y conservó los tres objetos. |
| Responder `yes please` después de ofrecer 2 ratas | No hubo pago y se conservaron los cadáveres. |
| Repetir con `2 dead rats → yes` | Retiró las 2 frescas, pagó 4 gp y conservó la descompuesta. |
| Ofrecer la descompuesta (`3995`) | Seymour la rechazó y el total siguió en 4 gp. |

La prueba de lotes usó cadáveres preparados antes de entrar al juego. La prueba individual obtuvo el cadáver cazando en Astra. [Diálogo de Seymour](https://tibia.gg/en/wiki/seymour) · [Referencia histórica de lotes](https://xtibia.com/forum/topic/133774-npc-seymour-de-rookgaard/)

## Short Sword Quest

El cofre `2472` con UID `64130` en `32171,32197,7` contiene el cuaderno (`2821`). Amber aparece en `32103,32182,8`. El intercambio registrado en Mateuz usa `hi → book → yes` y entrega una Short Sword (`3294`). [Guía de Short Sword para 8.60](https://tibia-wiki.com/8.60/en/quests/Short_Sword_Quest)

El cofre rechazó el primer uso por falta de espacio. Después de preparar
capacidad suficiente, el mismo personaje cobró el cuaderno desde
`32170,32197,7` y comprobó que el segundo uso se rechazaba. En esa sesión,
llevó el cuaderno a pie desde el muelle. Los cambios de piso quedaron registrados.

| Paso | Entrada | Llegada |
| --- | --- | --- |
| Subida del paso norte | `32091,32168,7` | `32091,32167,6` |
| Bajada al pueblo | `32091,32178,6` | `32091,32179,7` |
| Escalera de la Academia | `32096,32190,7` | `32096,32191,8` |

Desde `32103,32184,8`, Amber retiró la libreta del muelle y entregó una
Short Sword. El intento siguiente, con el cuaderno ya entregado, no dio
otra espada. En una segunda prueba con un cuaderno preparado, `yes please`
dejó el cuaderno intacto. Con 16 oz libres, `yes` tampoco consumió el
cuaderno. Tras soltar el escudo, repetir `yes` completó el canje.
