# Alawar's Vault — acceso por Senja

La palanca AID 4210 del mapa convertido está en `32180,31633,8`, bajo un campo. La adaptación de Mateuz coloca cuatro muros bloqueantes Client ID `2128` en `32186–32189,31626,8` al arrancar y cancela su decaimiento. La primera prueba detectó que los muros originales `2129` desaparecían durante el arranque. Al usar la palanca se retiran los cuatro muros y se consume la palanca, como en el script de referencia.

El mapa de referencia enlaza el campo de fuerza de Senja `32187,31622,8` con la cámara en `32107,31567,9`. El portal de salida figura en `32107,31566,9`.

Los cofres UID 9212 en `32105,31567,9` y UID 9213 en `32109,31567,9` clonan las perlas blancas y la broadsword del mapa. El servidor registra el reclamo por cofre y personaje después de entregar el premio. La ruta larga de Folda ya tiene activados los cofres y el acceso con pico descritos abajo.

El motor confirmó que la palanca quitó los cuatro muros. Dos personajes probaron los cofres desde Astra con teletransporte directo. En ambos casos recibieron el premio y se bloqueó el segundo intento. Queda pendiente recorrer el trayecto completo desde la entrada de Senja.

[Prueba de la palanca](resultados/pruebas-alawar/motor.tsv) · [Observaciones de Astra](resultados/pruebas-alawar/observaciones.jsonl)

[Guía de Alawar's Vault para 8.60](https://tibia-wiki.com/8.60/en/quests/Alawars_Vault_Quest)

## Ferry y ruta corta

1. Nielson, al noroeste de Carlin (`32233,31675,7`), lleva a Senja
   con `hi → senja → yes` por 20 gp. La llegada es `32128,31664,7`.
2. Bajo el castillo, quitar el campo de `32180,31633,8` con Destroy Field.
   Usar la palanca AID 4210 y comprobar que se retiran los cuatro muros.
3. Entrar por `32187,31622,8`, cobrar ambos cofres en la cámara y salir
   por `32107,31566,9` hacia `32189,31625,4`.
4. Anderson está en `32127,31660,7`. Con `hi → tibia → yes` se vuelve
   gratis al muelle cerca de Carlin, en `32235,31674,7`.

Los viajes entre Senja, Folda y Vega cuestan 10 gp. En Lua se probaron
las confirmaciones y tarifas registradas de los cuatro barqueros. Las
casillas de llegada existen en el OTBM. Falta hacer el recorrido completo
en Astra. [Tarifas de Senja](https://tibia.pl/strona/travel-senja)

## Ruta larga por Folda

| Punto | Coordenada en Mateuz | Comprobación |
| --- | --- | --- |
| Cofre UID 9214 | `32030,31688,8` | Copper Key 4503. |
| Puerta AID 4503 | `32035,31642,8` | Abre con la llave de Folda. |
| Suelo AID 131 | `32040,31636,8` | Usar pico para caer a `32040,31636,10`. |
| Cofre UID 9230 | `32172,31602,10` | Copper Key 4501. |
| Cofre UID 9211 | `32201,31571,10` | Bolsa del mapa con Copper Key 4502 y los premios interiores. |
| Puertas AID 4502 | `32107,31568,9` y `32108,31568,9` | Probar la llave y la salida a los dos cofres principales. |

En el OTBM se cotejaron los tres cofres, las puertas y los dos pisos
bajo el agujero. En Lua se probaron el descenso, los cierres de las
puertas al arrancar, los tres premios y el reintento por falta de
espacio. El cofre UID 9211 ya contiene 33 gp en las dos copias locales del
OTBM. Se verificó que solo cambió la cantidad de la moneda. Falta
recorrer ambas rutas en Astra y cobrar la bolsa en una instancia
que haya cargado el mapa corregido.
