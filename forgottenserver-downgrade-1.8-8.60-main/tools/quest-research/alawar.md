# Alawar's Vault — acceso por Senja

La palanca AID 4210 del mapa convertido está en `32180,31633,8`, bajo un campo. La adaptación de Mateuz coloca cuatro muros bloqueantes Client ID `2128` en `32186–32189,31626,8` al arrancar y cancela su decaimiento. La primera prueba detectó que los muros originales `2129` desaparecían durante el arranque. Al usar la palanca se retiran los cuatro muros y se consume la palanca, como en el script de referencia.

El mapa de referencia enlaza el campo de fuerza de Senja `32187,31622,8` con la cámara en `32107,31567,9`. El portal de salida figura en `32107,31566,9`.

Los cofres UID 9212 en `32105,31567,9` y UID 9213 en `32109,31567,9` clonan las perlas blancas y la broadsword del mapa. El servidor registra el reclamo por cofre y personaje después de entregar el premio. La ruta larga de Folda ya tiene activados los cofres y el acceso con pico descritos abajo.

El motor confirmó que la palanca quitó los cuatro muros. En la prueba
posterior desde el muelle de Carlin, el bot tomó el ferry y caminó hasta
la cámara. Astra comprobó tres White Pearls, una Broadsword, el rechazo
de los segundos cobros y el regreso gratuito en el ferry de Anderson.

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

El bot atraviesa el tramo de campos del sótano de una casilla por vez.
El recorrido automático de Astra se detuvo al intentar cruzarlo en un
solo tramo. Para llegar a Anderson hay que abrir las puertas de
`32133,31662,7` y `32132,31658,7`.

Los viajes entre Senja, Folda y Vega cuestan 10 gp. En Lua se probaron
las confirmaciones y tarifas registradas de los cuatro barqueros.
[Tarifas de Senja](https://tibia.pl/strona/travel-senja)

## Libro de magias

Antes de zarpar, el bot abrió el Spellbook del Knight sin premium.
Mateuz envió 12 magias de su repertorio. El bot reconoció Light y Wound
Cleansing, excluyó de sus lanzamientos Haste y Ultimate Healing,
comprobó la reserva de maná y lanzó Light. La recarga vino del servidor
y el bot rechazó el segundo intento mientras seguía activa.

El libro se abre con el uso habitual. Los datos para Astra incluyen las
palabras, el identificador del servidor y los requisitos. Las magias
internas, deshabilitadas o sujetas a premium para una cuenta gratuita
quedan fuera del catálogo del bot. La prueba Lua también verificó la
segmentación de catálogos superiores al límite de un paquete.

## Ruta larga por Folda

| Punto | Coordenada en Mateuz | Comprobación |
| --- | --- | --- |
| Cofre UID 9214 | `32030,31688,8` | Copper Key 4503. |
| Puerta AID 4503 | `32035,31642,8` | Abre con la llave de Folda. |
| Suelo AID 131 | `32040,31636,8` | Usar pico para caer a `32040,31636,10`. |
| Cofre UID 9230 | `32172,31602,10` | Copper Key 4501. |
| Cofre UID 9211 | `32201,31571,10` | Bolsa del mapa con Copper Key 4502 y los premios interiores. |
| Puertas AID 4502 | `32107,31568,9` y `32108,31568,9` | Probar la llave y la salida a los dos cofres principales. |

En Astra, un scout recogió la Copper Key 4503 del cofre UID 9214, caminó hasta la puerta en `32035,31642,8`, la abrió y continuó hasta el agujero. El pico lo llevó a `32040,31636,10`. Un jugador sin llave comprobó antes el rechazo «It is locked.» La ruta hacia la puerta pasa por `x=31935` en el piso 8.

En una segunda prueba con el mapa corregido, el cofre UID 9211 dio 33 gp, Dark Helmet, Copper Key 4502, 4 Throwing Knives y una Blank Rune. La bolsa se cobró una sola vez. Ese scout abrió la puerta 4502 en `32108,31568,9`, cobró las tres perlas y la Broadsword y utilizó el portal a Senja. Regresó con Anderson a `32235,31674,7` con los 33 gp intactos.

La revisión del mapa que debe cargarse para reproducir los 33 gp está en el repositorio del mapa. Su SHA-256 es `cf179ee0a6cd8a3685677e53d2dd676c87c19a66e434840b52b2fc60bda0da45`. El tesoro de este servidor clona el contenido del OTBM, por lo que cada instalación obtiene la cantidad de la revisión que cargue. [Mapa corregido](https://github.com/Javiieer/Global-tfs-1.8-860-map/commit/50b6225560c08296ba9e495bf35ebb68d94567b9) · [Planes y evidencia en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/8fa07d9/assets/qa/folda-repo.md)

Los dos escenarios cubrieron 349 pasos. El 26 de noviembre, un solo scout de grupo 1 completó el recorrido continuo con ese mapa en 680 comprobaciones de Astra. Tomó el ferry de Nielson por 20 gp, se internó en Folda, obtuvo las llaves 4503 y 4501 y llegó con pico al cofre del Dark Helmet. La bolsa tuvo 33 gp y rechazó un segundo cobro. La 4502 de la bolsa abrió la puerta del tesoro. El scout cobró las tres perlas y la Broadsword, salió por Senja y volvió gratis con Anderson a `32235,31674,7`, donde conservó los 33 gp y los premios principales. [Plan y evidencia de la ruta larga](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/qa-transiciones/assets/qa/folda-repo.md#recorrido-completo-desde-carlin)

## Evidencia en Astra

- Ruta corta completa con un perfil nuevo y un Knight de grupo 1. Ejecución `6a18f14f276f4dd28e644eec381c862e`. Terminó con las tres perlas y la espada en `32235,31674,7`.
- Mapa Client ID `b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`.
- TSV ampliado `31955,31524,3:32258,31705,11`, SHA256 `b683924f7cffb9ea5235a3f9c3bfa1506d79b6bbe06ae6c1660bb5fcaf260b04`.
