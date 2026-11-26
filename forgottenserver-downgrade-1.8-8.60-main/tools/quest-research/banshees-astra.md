# The Queen of the Banshees · auditoría en Astra

El 25 de noviembre de 2026 se probaron los siete sellos por separado con scouts de grupo 1. Ollama local eligió el orden de ejecución 1–7. La prueba aisló las palancas, los materiales y las llamas cuando un bloqueo impedía avanzar a la siguiente sala. [Planes y resultados por sello](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/7a8f26d8069ecd2cfc18b477e9b735fb3c32b767/assets/qa/banshees-seals.md)

| Sello | Resultado y trabajo pendiente |
| --- | --- |
| Hidden | El seguimiento de [Hidden Seal](banshees-hidden.md) confirmó la escalera, el pick, la llama, el regreso y el progreso individual. |
| Plague | El seguimiento de [Plague Seal](banshees-plague.md) confirmó la ofrenda de dos perlas, ambos portales, la llama, el regreso y el progreso individual. |
| Demonrage | El seguimiento de [Demonrage Seal](banshees-demonrage.md) confirmó los dos Warlocks, la secuencia de palancas, el traslado por la llama y el regreso. |
| Sacrifice | El seguimiento de [Sacrifice Seal](banshees-sacrifice.md) confirmó la ofrenda individual, el rechazo del agua y de la ofrenda ajena, la llama y el regreso. |
| True Path | AID 50014 y 50015 devolvieron el mismo aviso protegido. La llama queda sin verificar, pues el scout de su sala apareció en el templo. Queda validar la ruta según cada baldosa y comprobar la llama. |
| Logic | Cuatro palancas alternaron y las hogueras observadas siguieron como Client ID 1998. La llama UID 50011 se pudo pisar sin traslado. Quedan el cambio de las hogueras y la validación de la combinación. |
| Kiss | La Reina contestó al diálogo y rechazó al scout por faltar Sacrifice. Queda comprobar el beso y el acceso a los premios con los seis sellos ganados en juego. |

## Causa comprobada en los pisos

El evento genérico en [tiles.lua](../../data/scripts/movements/others/tiles.lua) interpreta como requisitos de nivel los AID de los pisos 431 con valor desde 1000. En la ronda inicial Astra reprodujo ese rechazo para AID 50014, 50015 y 50016. El evento de Demonrage ya atiende AID 50016 en sus dos placas cotejadas. Las baldosas AID 50014 y 50015 de True Path siguen pendientes.

En el primer lote, la alternancia de palancas correspondía al [transformador genérico](../../data/scripts/actions/others/transforms.lua). El diálogo de la [Reina](../../data/npc/crystalserver/quests/the_queen_of_the_banshees.lua) distingue el progreso individual. La ruta compartida de los muros ya estaba comprobada en [White Raven](white-raven-astra.md).

Los controles confirmaron los componentes descritos. La cadena de seis sellos y el beso siguen pendientes de una prueba integral.

- Mapa de QA `b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`.
- TSV `edf1a12eb4be35b31effea25617e87d5e1c434be94122495ff4889fe5d811e4e`.
- Ambas perlas con un solo scout, ejecución Astra `49843aa98bfd480db81611784773873d`.

[Referencia de la quest en 8.60](https://tibia-wiki.com/8.60/en/quests/The_Queen_of_the_Banshees_Quest)
