# Rookgaard 8.60 · Ronda de cinco quests

25 de noviembre de 2026. Astra entró por protocolo 860 en una instancia aislada de Mateuz TFS 1.8 con el OTBM ClientID del servidor y el `items.otb` de Mateuz. Los personajes eran de nivel 8, sin vocación y de grupo 1. Se prepararon sus posiciones y herramientas antes de conectarlos. Cada movimiento, uso de objeto y diálogo que se describe se ejecutó en Astra.

[Registro de Astra y TFS](resultados/rookgaard-ronda-2026-11-25/evidencia.txt)

## Torch

Desde la Academia en `32096,32191,7`, el personaje bajó a `32096,32191,8`, cruzó dos puertas y se detuvo en `32095,32170,8`. La pared de `32095,32169,8` bloqueó el intento de caminar al norte. La palanca AID `5642` en `32094,32170,8` quitó el muro. El personaje cruzó las siguientes puertas, recibió una Torch (`2920`) del cofre UID `64100` en `32092,32162,8` y volvió a la Academia por la escalera. El segundo uso del cofre se rechazó.

En otro arranque la rata del spawn repuesto en `32094,32163,8` atacó a los exploradores. Uno abrió paso al hacerla huir, cobró su propia Torch y comprobó el bloqueo del segundo intento. El muro se prepara cerrado al arrancar y la palanca lo deja abierto durante esa ejecución, conforme a la lógica de Mateuz. [Ruta histórica de Torch](https://tibia.gg/en/wiki/torch-quest)

## Student Book

Se restauró la caja `2473` con UID `64135` y el libro `7879` en `32097,32187,8` del OTBM local. La revisión publicada del mapa en GitHub ya contenía esa caja. El parche de restauración local comprueba la casilla y deja un respaldo del OTBM al aplicar la corrección.

Astra registró el descenso desde la Academia, el cobro de un Your Student Book, el rechazo del segundo intento y la subida por la misma escalera. Otro personaje recibió el rechazo con 6 oz de capacidad y cobró el libro al repetir tras recuperar capacidad en la instancia de prueba. Su siguiente intento también se rechazó. [Ubicación histórica](https://www.tibiawiki.com.br/wiki/Discuss%C3%A3o%3AYour_Student_Book_Quest)

## Dragon Corpse

La pala abre el agujero en `32166,32216,8`. Se baja a `32166,32216,9` y se usa la guadaña sobre el trigo que corta el corredor norte en `32170,32214,9`, `32171,32214,9` y `32172,32214,9`. El trigo en `32165,32218,9` se puede segar, pero su ramal termina allí.

El mismo personaje abrió con pala, segó el trigo, cruzó el fuego usando Small Health Potions y cobró del cuerpo UID `64122` en `32179,32224,9`. Astra mostró la bolsa (`2853`) con Copper Shield (`3430`) y Legion Helmet (`3374`) y rechazó el segundo cobro. Regresó por los campos y usó la escalera `1948` para salir a `32166,32217,8` con 145 HP. La prueba empezó dentro de Bear Cave junto al agujero. [Guía 8.60 de Dragon Corpse](https://tibia-wiki.com/8.60/en/quests/Dragon_Corpse_Quest)

## Minotaur Hell

Astra confirmó en una misma sesión la Carlin Sword (`3283`, UID `64125`, `32124,32064,12`), la bolsa con 10 Arrow (`3447`) y 4 Poison Arrow (`3448`, UID `64126`, `32127,32065,12`), y la Fishing Rod (`3483`, UID `64127`, `32130,32066,12`). Los tres cofres rechazaron un segundo cobro por separado.

El primer personaje murió por los minotauros después de cobrar. Otro personaje comprobó a pie el acceso de `32134,32065,11` a `32134,32066,12` y la salida por la escalera de `32134,32065,12` a `32134,32064,11`. La prueba posterior verificó el recorrido completo y los tres cobros después de reiniciar. [Minotaur Hell en Astra](minotaur-hell-astra.md) [Guía 8.60 de Minotaur Hell](https://tibia-wiki.com/8.60/en/quests/Minotaur_Hell_Quest)

## Captain Iglues Treasure

El cofre UID `64118` en `32039,32121,13` entregó una bolsa con 2 Salmon (`3579`) y bloqueó el segundo cobro. Astra abrió el cofre de reposición en `32038,32121,13` y mostró 12 Salmon y una Stamped Letter (`3506`). La prueba del motor retiró la carta y un salmón, ejecutó la misma reposición que usa el guardado diario y confirmó que recuperó las cantidades y el título de la carta. Una segunda ejecución conservó las cantidades. La corrección distingue un UID persistente del identificador temporal que Lua devuelve al consultar un objeto normal.

En la Academia, Amber aceptó `salmon → yes`, descontó un salmón y enseñó `pixo`. Un `yes please` preservó ambos salmones y un intento sin salmón fue rechazado. La palabra `salmon` entraba en el diálogo de Al Dee por contener `al`. Tras limitar esas palabras al nombre, también se comprobó que `al dee` conserva su respuesta. Falta enlazar la torre, la sala y el regreso a Amber a pie con el mismo personaje. [Guía 8.60 de Captain Iglues](https://tibia-wiki.com/8.60/en/quests/Captain_Iglues_Treasure_Quest)
