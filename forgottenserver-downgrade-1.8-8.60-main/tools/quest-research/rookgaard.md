# Pruebas de Rookgaard 8.60

Los disparadores se conservan en el OTBM convertido. Mateuz entrega el
objeto y guarda el cobro únicamente cuando entra al inventario.

| Punto | Coordenadas | AID | Premio |
|---|---|---|---|
| Tabla de Doublet | 32084,32181,8 | 5639 | Doublet (3379) |
| Palmera de Studded Shield | 32172,32169,7 | 5641 | Banana (3587) |
| Willie | 32046,32204,7 | NPC de Mateuz | Studded Shield (3426) |

La [primera ronda en Astra](resultados/pruebas-rookgaard/clasificacion.csv)
confirmó que la tabla entrega el Doublet y la palmera entrega una banana.
Ambos objetos bloquearon el segundo cobro. La primera ronda no detectó
la banana en la mano del personaje. Ajustamos el perfil para revisar los
slots equipados además de la mochila. La [segunda ronda](resultados/prueba-willie/clasificacion.csv)
confirmó que la palmera seguía bloqueada y que Willie cambió la banana
por el Studded Shield. El escudo quedó guardado en el inventario.

[Doublet 8.60](https://tibia-wiki.com/8.60/en/quests/Doublet_Quest)
· [Studded Shield 8.60](https://tibia-wiki.com/8.60/en/quests/Studded_Shield_Quest)

## Studded Legs

El 25 de noviembre de 2026, un personaje Premium de grupo 1 y sin vocación
subió en Astra desde `32000,32140,7` con una cuerda (`3003`). La prueba
usó la copia aislada de Mateuz con el mapa ClientID y el `items.otb` del
proyecto.

| Punto de cuerda | Llegada |
| --- | --- |
| `32000,32139,7` | `32000,32140,6` |
| `32000,32137,6` | `32000,32138,5` |
| `32002,32140,5` | `32002,32141,4` |
| `32000,32140,4` | `32000,32141,3` |

En la cima, Mateuz entrega una Honey Flower (`2984`) en el cofre
`2472`, UID `64131`, AID `2000`, en `32005,32139,3`. Astra
confirmó que la flor entró al inventario y que el segundo uso se rechazó.
El mismo personaje bajó los cuatro pisos y regresó a `32000,32140,7`
con la flor. La guía de 8.60 ubica la flor en una planta de la cima.
[Guía de Studded Legs 8.60](https://tibia-wiki.com/8.60/en/quests/Studded_Legs_Quest)

Lee’Delle aparece en `32024,32196,7`. El canje se probó desde
`32026,32195,7`. Con 1 oz libre, conservó las dos flores del personaje de prueba.
Al soltar el escudo, cada `honey flower` entregó un par de Studded Legs
(`3362`) y descontó una flor. Al agotarlas, el siguiente intento no
entregó otro par.

El personaje que subió a la torre volvió a entrar junto a Lee’Delle con
la flor que había guardado. En Astra, `hi → honey flower → bye` retiró esa flor,
entregó las Studded Legs y cerró el diálogo. Queda por recorrer a pie
el tramo entre la base de la torre y la tienda.
[Registro de Astra y TFS](resultados/studded-legs/evidencia.txt)
