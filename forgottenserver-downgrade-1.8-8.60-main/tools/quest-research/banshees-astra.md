# The Queen of the Banshees · auditoría en Astra

El 25 de noviembre de 2026 se probaron los siete sellos por separado con scouts de grupo 1. Ollama local eligió el orden de ejecución 1–7. La prueba aisló las palancas, los materiales y las llamas cuando un bloqueo impedía avanzar a la siguiente sala. [Planes y resultados por sello](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/7a8f26d8069ecd2cfc18b477e9b735fb3c32b767/assets/qa/banshees-seals.md)

| Sello | Resultado y trabajo pendiente |
| --- | --- |
| Hidden | El seguimiento de [Hidden Seal](banshees-hidden.md) confirmó la escalera, el pick, la llama, el regreso y el progreso individual. |
| Plague | El seguimiento de [Plague Seal](banshees-plague.md) confirmó la ofrenda de dos perlas, ambos portales, la llama, el regreso y el progreso individual. |
| Demonrage | El seguimiento de [Demonrage Seal](banshees-demonrage.md) confirmó los dos Warlocks, la secuencia de palancas, el traslado por la llama y el regreso. |
| Sacrifice | El seguimiento de [Sacrifice Seal](banshees-sacrifice.md) confirmó la ofrenda individual, el rechazo del agua y de la ofrenda ajena, la llama y el regreso. |
| True Path | El seguimiento de [True Path Seal](banshees-true-path.md) confirmó las diez baldosas seguras, la devolución por pisar una incorrecta, la llama y el retorno. |
| Logic | El seguimiento de [Logic Seal](banshees-logic.md) confirmó las seis palancas, el rechazo de la combinación errónea y el paso con la combinación compartida. |
| Kiss | El control inicial rechazó al scout sin el sello Sacrifice. El recorrido posterior confirmó la aceptación de los seis sellos, el beso y el destino `32202,31812,8`. |

## Causa comprobada en los pisos

El evento genérico en [tiles.lua](../../data/scripts/movements/others/tiles.lua) interpreta como requisitos de nivel los AID de los pisos 431 con valor desde 1000. En la ronda inicial Astra reprodujo ese rechazo para AID 50014, 50015 y 50016. Demonrage atiende AID 50016 en sus dos placas. True Path atiende AID 50014 y 50015 en su cuadrícula.

En el primer lote, la alternancia de palancas correspondía al [transformador genérico](../../data/scripts/actions/others/transforms.lua). El diálogo de la [Reina](../../data/npc/crystalserver/quests/the_queen_of_the_banshees.lua) distingue el progreso individual. La ruta compartida de los muros ya estaba comprobada en [White Raven](white-raven-astra.md).

## Recorrido con un solo personaje

El 26 de noviembre se encadenaron los seis primeros sellos con `Tb Marathon Eadpbgnmcp`, un Elite Knight de QA, nivel 240 y grupo 1. Empezó junto a la palanca de Hidden. El scout ganó los sellos por las mecánicas del mapa. Las reanudaciones conservaron el progreso del mismo personaje, incluida la recuperación en la última casilla validada tras morir al desconectarse en Demonrage.

| Tramo | Observación de Astra |
| --- | --- |
| Hidden y Logic | Se comprobaron ambas llamas y retornos. Para pasar el Ghost hacia True Path se sustituyó el arma física por una Fire Sword. |
| True Path, Sacrifice y Demonrage | Se completaron las diez baldosas, el altar con un vial propio y la secuencia de cinco palancas después de invocar a los Warlocks. Los campos de veneno se cruzaron con pasos adyacentes. |
| Plague | Astra confirmó que el pico abre los suelos AID 101 de `32204,31887,14` y `32165,31890,14`. El personaje entregó las dos perlas y la llama lo llevó a `32272,31849,15`. |
| Kiss | La Reina reconoció el progreso de ese mismo personaje y lo trasladó a la cueva. La consulta de solo lectura a la base de QA confirmó que se guardaron los siete sellos y los dos permisos de puerta. Astra usó la escalera y llegó a la superficie. El paso del tester se actualizó para comprobar la posición al concluir el diálogo. |

Las dos coordenadas de Plague usan el mismo Client ID de piso que Hidden. El ajuste de [la acción del pico](../../data/scripts/lib/register_actions.lua) está limitado a los suelos verificados. El TSV se amplió hacia el oeste para incluir ambos extremos del segundo paso. [Plan y corridas](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/qa-transiciones/assets/qa/banshees-marathon.md)

## Sala de recompensas

El scout regresó desde la superficie por Ghostlands y cruzó los muros temporizados al accionar la palanca oeste antes de la este. Astra confirmó ambos cruces dentro de 75 segundos de pasos desde la primera palanca. Al llegar al salón, la comprobación de movimiento aún rechazaba el identificador de progreso que había concedido la Reina. La acción de apertura y el paso de las puertas de Banshees comparten ahora la misma comprobación.

- `d0e2b6dcf78542d2be023da4144e8558` confirmó la entrada, la puerta de nivel 60, las siete puertas de sellos y la bajada al salón. El primer cofre conservó su premio cuando faltó espacio en la bolsa.
- `64895313b94649b5afdd5469ecf551b5` confirmó los seis cobros, el rechazo de cada segundo intento y los seis premios en inventario. El portal UID 50022 llevó al personaje de `32219,31913,15` a `32221,31859,7` y registró la salida.
- `ae4a4f5a13ea4ab4b89f90f8c48266e3` confirmó el rechazo de reingreso con el mismo scout al volver a iniciar sesión. Se situó al scout ante la puerta en QA solo para repetir ese control. Murió tras desconectarse después de comprobar el rechazo.
- Después del reinicio de QA se verificaron en MariaDB los seis registros de cobro `9165–9170` y el registro persistente de salida.

Los cofres conservan los objetos internos del OTBM. Entregan Stealth Ring, Stone Skin Amulet, Tower Shield, Giant Sword, 100 Platinum Coins y Boots of Haste. El portal del OTBM tenía destino vacío. La coordenada de salida a Ghostlands se cotejó con la cueva y el punto de retorno del archivo histórico local de 8.6. [Código de cofres y portal](../../data/scripts/quests/alkurius/banshees_final_room.lua)

- Mapa de QA `b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`.
- TSV `edf1a12eb4be35b31effea25617e87d5e1c434be94122495ff4889fe5d811e4e`.
- Ambas perlas con un solo scout, ejecución Astra `49843aa98bfd480db81611784773873d`.
- Recorrido de un solo personaje, TSV ampliado `e5d1afa01e705f3168e28e79f05f4fd88a613773541b5c221315d063575c14dc`.
- Ejecutable TFS de QA SHA-256 `f032faf570de94036e0b0925b99fd0ac9488c15840d42b863fe10789b5dfc876`, con base del servidor `d138fa502514587a5356e58ac2af05b6bf73943b`.

[Referencia de la quest en 8.60](https://tibia-wiki.com/8.60/en/quests/The_Queen_of_the_Banshees_Quest)
