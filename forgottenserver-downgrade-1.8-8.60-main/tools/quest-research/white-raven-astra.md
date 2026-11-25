# White Raven Monastery · Carlin

**Acceso a Isle of the Kings aprobado en Astra el 25 de noviembre de 2026.**
Un Knight de nivel 80 y grupo 1 hizo los dos recorridos consecutivos en
Mateuz TFS 1.8. La cuenta de pruebas inició con pala, cuerda, equipo y
10 gp. El personaje obtuvo el broche en juego y volvió a iniciar sesión
para comprobar que todavía lo llevaba antes de entregarlo.

| Paso | Posición en Mateuz | Resultado |
| --- | --- | --- |
| Entrada a Ghostlands | `32218,31767,7` | Abrió el paso con pala, cruzó bajo el muro y salió con cuerda. |
| Casa abandonada | `32246,31837,7` | Bajó por la casa y recorrió la cripta durante el combate. |
| Family Brooch | `32248,31866,8`, UID 2286 | El ataúd entregó un broche Client ID 3205 y rechazó un segundo cobro. El personaje volvió con él a `32219,31767,7`. |
| Casa de Dalbrect | `32219,31755,7` y `32213,31756,7` | Abrió las dos puertas y subió por la escalera de `32211,31757,7`. |
| Dalbrect | Probado desde `32207,31757,6` | Rechazó `passage` antes de la entrega. Al decir `brooch → yes → yes`, retiró el broche y conservó los 10 gp hasta confirmar el viaje. |
| Isle of the Kings | `32190,31957,6` | `passage → yes` retiró los 10 gp y desembarcó al jugador en la isla. |
| Costello | Probado desde `32177,31937,7` | `hi → fugio → yes` activó el encargo de buscar a Fugio en Ghostlands. |
| Regreso | `32189,31957,6` → `32204,31756,6` → `32219,31767,7` | Captain Jack aceptó `hi → tibia → yes`. El personaje regresó con 0 gp y salió a pie de la casa de Dalbrect. |

## Investigación del diario

La entrada de la cueva está en `32223,31860,7`. El OTBM de Mateuz
contiene el diario Client ID 3212, con su texto, dentro del cadáver
UID 51003 en `32262,31861,11`. El análisis de terreno ubica los dos
muros Client ID 2128 en `32259,31890,10` y `32259,31891,10`, en el
paso hacia el descenso de `32262,31887,10`. El mapa conserva las palancas
UID 49999 en `32210,31888,12` y UID 49998 en `32313,31908,12`.
Queda adaptar y probar su efecto, el cierre del paso, el cobro del diario
y su entrega en Astra. La guía de 8.60 indica una mochila con el diario
y un Blessed Ankh al entregarlo a Costello. [Guía de 8.60](https://tibia-wiki.com/8.60/en/quests/The_White_Raven_Monastery_Quest)

## Evidencia

- Family Brooch, ejecución `4f32ffa5f5b14bcd88c5c1a6b8753f7b`.
- Pasaje, ejecución `19d60c61781b4cbbbb25a74203158929`.
- Mapa Client ID `b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`.
- TSV `eab1a0e9ae2403aa753949c7e3407b629c44adb2d5d61edbe9f6246386917afb`.
