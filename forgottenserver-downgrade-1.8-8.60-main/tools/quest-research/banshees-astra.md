# The Queen of the Banshees · auditoría en Astra

El 25 de noviembre de 2026 se probaron los siete sellos por separado con scouts de grupo 1. Ollama local eligió el orden de ejecución 1–7. La prueba aisló las palancas, los materiales y las llamas cuando un bloqueo impedía avanzar a la siguiente sala. [Planes y resultados por sello](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/7a8f26d8069ecd2cfc18b477e9b735fb3c32b767/assets/qa/banshees-seals.md)

| Sello | Resultado y trabajo pendiente |
| --- | --- |
| Hidden | UID 50002 alternó de estado y las casillas observadas se conservaron. La llama UID 50004 dejó al scout en su posición. Faltan la apertura de la escalera y la prueba del traslado, los monstruos y el progreso del sello. |
| Plague | El mismo scout dejó las dos perlas en sus pedestales. El portal AID 50017 conservó la posición y las perlas. La llama UID 50021 tampoco trasladó al scout de su sala. Faltan el consumo de las perlas, el traslado y el registro del progreso. |
| Demonrage | La placa AID 50016 rechazó al scout con el aviso genérico de piso protegido. Las cinco palancas alternaron al probarlas desde dentro. La llama UID 50020 se pudo pisar sin traslado. Quedan la invocación de Warlocks, la validación de la secuencia y el progreso individual. |
| Sacrifice | El vial creó un charco `2886` sobre UID 50013. Al pisar UID 50014, el scout permaneció en la llama. Queda registrar la ofrenda y habilitar el traslado. |
| True Path | AID 50014 y 50015 devolvieron el mismo aviso protegido. La llama queda sin verificar, pues el scout de su sala apareció en el templo. Queda validar la ruta según cada baldosa y comprobar la llama. |
| Logic | Cuatro palancas alternaron y las hogueras observadas siguieron como Client ID 1998. La llama UID 50011 se pudo pisar sin traslado. Quedan el cambio de las hogueras y la validación de la combinación. |
| Kiss | La Reina contestó al diálogo y rechazó al scout por faltar Sacrifice. Queda comprobar el beso y el acceso a los premios con los seis sellos ganados en juego. |

## Causa comprobada en los pisos

El evento genérico en [tiles.lua](../../data/scripts/movements/others/tiles.lua) interpreta como requisitos de nivel los AID de los pisos 431 con valor desde 1000. AID 50014, 50015 y 50016 quedan sujetos a niveles 49 014, 49 015 y 49 016. Astra reprodujo el mismo rechazo para las placas de ambos sellos. La corrección requiere asociar esas casillas con los eventos de sus sellos y limitar la excepción a los puntos cotejados del OTBM.

La alternancia de palancas corresponde al [transformador genérico](../../data/scripts/actions/others/transforms.lua). El diálogo de la [Reina](../../data/npc/crystalserver/quests/the_queen_of_the_banshees.lua) sí distingue el progreso de Sacrifice. La ruta compartida de los muros ya estaba comprobada en [White Raven](white-raven-astra.md).

Los controles confirmaron los componentes descritos. La cadena de seis sellos y el beso siguen pendientes de una prueba integral.

- Mapa de QA `b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`.
- TSV `edf1a12eb4be35b31effea25617e87d5e1c434be94122495ff4889fe5d811e4e`.
- Ambas perlas con un solo scout, ejecución Astra `49843aa98bfd480db81611784773873d`.

[Referencia de la quest en 8.60](https://tibia-wiki.com/8.60/en/quests/The_Queen_of_the_Banshees_Quest)
