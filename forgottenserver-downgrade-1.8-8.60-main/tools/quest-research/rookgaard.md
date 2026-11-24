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

Wasp Tower tiene como entrada de referencia `32000,32139,7`. Tras subir con
cuerda, Mateuz conserva la Honey Flower (2984) dentro del cofre UID 64131,
AID 2000, en `32005,32139,3`. El cofre ya está registrado para cobro único.
La guía clásica describe una planta en el último piso. Queda pendiente
validar el aspecto de ese punto en Nexa si se quiere recuperar la planta.

Lee’Delle (`32024,32196,7`) ya tiene el canje de Honey Flower (2984) por Studded Legs (3362).
El canje conserva la flor cuando el premio no cabe y admite una entrega
por cada flor. En Astra queda probar la subida, la recogida, el canje con
espacio y sin espacio, y un segundo canje con otra flor.

[Wasp Tower](https://www.tibiawiki.com.br/wiki/Wasp_Tower)
· [Studded Legs 8.60](https://tibia-wiki.com/8.60/en/quests/Studded_Legs_Quest)

[Doublet 8.60](https://tibia-wiki.com/8.60/en/quests/Doublet_Quest)
· [Studded Shield 8.60](https://tibia-wiki.com/8.60/en/quests/Studded_Shield_Quest)
