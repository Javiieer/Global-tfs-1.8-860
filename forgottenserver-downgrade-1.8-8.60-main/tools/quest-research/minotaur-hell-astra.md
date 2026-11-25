# Minotaur Hell Quest en Astra

Prueba realizada en una copia aislada de Mateuz TFS 1.8, protocolo 8.60.
El personaje Rook Minotaur Scout era del grupo 1, empezó en nivel 12 y
llevó Katana, escudo, protección de Rookgaard y Small Health Potions.
La prueba comprueba la ruta y las recompensas con ese equipo.
La guía histórica describe el acceso desde el puente de nivel 2,
Wolf Maze y los tres cofres finales. [Guía 8.60](https://tibia-wiki.com/8.60/en/quests/Minotaur_Hell_Quest)

| Paso | Coordenadas |
| --- | --- |
| Comienzo y regreso al lado sur del puente | 32092,32183,7 |
| Cruce del puente | 32091,32177,6 → 32091,32169,7 |
| Entrada a las ruinas | 32094,32137,7 → 32094,32138,8 |
| Bajada al piso de orcos | 32126,32124,8 → 32126,32124,9 |
| Entrada a Wolf Maze | 32114,32092,9 → 32114,32092,10 |
| Descenso a la antesala | 32123,32050,10 → 32123,32050,11 |
| Entrada y salida de la sala final | 32134,32065,11 → 32134,32066,12 y 32134,32065,12 → 32134,32064,11 |
| Carlin Sword | UID 64125 en 32124,32064,12 |
| Bolsa con 10 Arrow y 4 Poison Arrow | UID 64126 en 32127,32065,12 |
| Fishing Rod | UID 64127 en 32130,32066,12 |

Astra verificó existencia de los tres premios antes de salir de la sala,
rechazo de cada segundo cobro y regreso vivo al puente con la espada,
la caña y las flechas todavía en el inventario. El escenario inspeccionó
las cantidades dentro de la bolsa. El primer intento de automatización
se detuvo al fijar un blanco fuera del alcance de la espada. La espera
en la escalera se ajustó para atender criaturas adyacentes.

Tras reiniciar TFS se comprobó el bloqueo de los tres cofres con el
mismo personaje en un punto de prueba al pie de la escalera final. La
segunda ejecución conservó los premios e inspeccionó el contenido
de la bolsa guardada.

El tester asoció las pruebas al SHA256 del OTBM importado. El escenario
reutilizable prepara las rutas desde un TSV más amplio que incluye
la escalera de Wolf Maze al norte de 32055.
[Escenario](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/main/assets/qa/minotaur-hell.lua) · [Bitácora](resultados/minotaur-hell/evidencia.txt)
