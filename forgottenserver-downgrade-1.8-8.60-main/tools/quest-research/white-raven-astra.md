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

La prueba usó el mismo explorador del broche y del pasaje, de grupo 1.
Cruzó Ghostlands con pala y cuerda, bajó al piso 13 entre las palancas y
peleó contra los monstruos que bloqueaban el camino. Las dos palancas
abren sus muros durante 100 segundos. Cada una rechazó un segundo uso
mientras estaba activa.

| Paso | Posición en Mateuz | Resultado |
| --- | --- | --- |
| Entrar a la cueva | `32223,31860,7` | El explorador caminó desde Carlin y descendió por Ghostlands. |
| Primera palanca | `32210,31888,12`, UID 49999 | Abre el muro de `32259,31890,10`. |
| Segunda palanca | `32313,31908,12`, UID 49998 | Abre el muro de `32259,31891,10`. La vuelta al muro usa cuerda desde el piso 13. |
| Cruce | `32259,31892,10` → `32262,31887,11` | En solitario el explorador llegó tras 146 segundos, fuera de la ventana de la primera palanca. En el reintento, el apoyo caminó desde `32211,31899,12` y accionó la primera palanca mientras el explorador operó la segunda y cruzó. |
| Cadáver de Fugio | `32262,31861,11`, UID 51003 | Entregó una mochila de cobro único. Astra comprobó el diario Client ID 3212, su texto original, el Torn Book, la Dirty Cape y las Worn Leather Boots. |
| Salida de la cámara | `32262,31887,11` → `32262,31889,10` → `32259,31892,10` | El bot subió con cuerda y usó el portal para salir por el lado exterior, con ambos muros cerrados. |
| Entrega a Costello | `32177,31937,7` | Después de volver a Carlin a pie y viajar otra vez con Dalbrect por 10 gp, hizo `hi → diary → yes`. Recibió un Blessed Ankh Client ID 3214. Al decir `diary` otra vez, Costello confirmó la entrega anterior. |
| Regreso final | `32204,31756,6` | Captain Jack lo llevó de vuelta gratis. El bot conservó un Blessed Ankh. |

El primer cobro en Astra detectó que el diario estaba anidado dentro de
una mochila del OTBM. Se corrigió el script para clonar esa mochila con
su contenido y sin perder atributos. El explorador murió durante la
desconexión en combate. Tras reiniciar la instancia aislada, el recorrido
se retomó en el punto ya alcanzado junto al cadáver, con el mismo personaje
y el equipo de pruebas repuesto. La prueba Lua comprobó el reintento con
inventario lleno, el cierre por temporizador, la espera si el muro está
ocupado y el cierre al bajar a la cámara.

## Puertas consagradas

La puerta este de `32171,31936,7` y la norte de `32169,31933,7`
tenían AID 1020 en el OTBM de Mateuz. El control de Astra reprodujo que
un jugador de nivel 80 podía abrir la este por nivel antes del encargo.
El archivo histórico de 8.6 identifica ambas con AID 2018 y las asocia
con el permiso concedido por Costello al aceptar la investigación de
Brother Fugio. [Guía de 8.60](https://tibia-wiki.com/8.60/en/quests/The_White_Raven_Monastery_Quest)

Mateuz comprueba el permiso de Costello al usar y al pisar las dos
puertas. Un mismo scout obtuvo el broche, pagó el ferry, comprobó que
ambas puertas estaban selladas y volvió a probar la este tras rechazar
el encargo. Al aceptar, cruzó la puerta este y bajó por la escalera a
`32167,31936,8`. Luego subió, cruzó la norte por ambos lados, volvió por
la este y regresó a Carlin con Captain Jack sin pagar otro viaje. El
permiso se conservó entre inicios de sesión y se verificó en MariaDB tras
detener QA. El recorrido se reanudó
en las posiciones guardadas cuando el tester se detuvo en el diálogo,
en la escalera o al encontrar a Costello en el camino. [Plan, coordenadas y reportes](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/qa-transiciones/assets/qa/white-raven-warded-doors.md)

## Evidencia

- Family Brooch, ejecución `4f32ffa5f5b14bcd88c5c1a6b8753f7b`.
- Pasaje, ejecución `19d60c61781b4cbbbb25a74203158929`.
- Nueva ronda de acceso, ejecuciones `c0338376b3ea4e2eadd236a47beac053` y `50dbed28fb0749f4a01a4ec9f21c7ae9`.
- Investigación en solitario, ejecución `52d8eed57a484c7e8a62a2eb69ca6272`.
- Cruce asistido, ejecución `3cd0fdb18d4f4ee09d46b2babb8a56da`. Apoyo, ejecución `58206cf10ea741c19ab8daa8fe452f77`.
- Cobro del diario, salida, canje y regreso, ejecución `f0101c79ab6f4a85862b029826b4f11d`.
- Mapa Client ID `b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`.
- TSV de investigación hasta el piso 15 `edf1a12eb4be35b31effea25617e87d5e1c434be94122495ff4889fe5d811e4e`.
