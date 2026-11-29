# Fanfare Quest · Carlin

**Astra PASS**, 25 de noviembre de 2026. Un personaje de grupo 1 de la
cuenta del Tester Bot hizo la ida y vuelta en la instancia aislada de
Mateuz TFS 1.8. Empezó cerca del puerto con cuerda y equipo de prueba.

| Paso | Posición en Mateuz | Resultado |
| --- | --- | --- |
| Puerto y casa | `32374,31813,7` → `32375,31810,7` | Llegó a pie y abrió la puerta de la casa. |
| Bone Key 3520 | `32376,31802,7`, UID 50031 | Recibió la llave Client ID 2973. El segundo intento fue rechazado. |
| Cementerio | `32408,31785,7` → `32404,31790,7` | Abrió la verja y bajó a la cripta. |
| Puerta de la cripta | `32400,31789,8`, AID 3520 | El uso directo devolvió «It is locked». La llave habilitó el paso. |
| Fanfare | `32390,31769,9`, UID 2282 | Tras bajar por `32392,31787,8` y pasar por los trolls, recibió la Fanfare Client ID 2955. El segundo intento fue rechazado. |
| Salida | `32392,31787,9` → `32392,31788,8` → `32374,31813,7` | Salió con cuerda y volvió al puerto con la llave y la Fanfare. |

El kit del primer intento tenía 65 pociones y entró por el flujo de
primer ingreso, que añadió equipo. El anuncio del cofre fue «There is
not enough room». El fixture definitivo evita ese equipo duplicado y
lleva 20 pociones. Astra registró 174 oz libres antes de cobrar la Fanfare
de 23 oz. Reiniciar TFS al comienzo de una ronda también devuelve la
puerta con AID 3520 al estado cerrado con llave.

Se corrigió un error del aviso de experiencia al matar trolls. Astra
confirmó el mensaje después de cargar la corrección. La ronda usó las
tasas de la instancia aislada y verifica las mecánicas de la quest.
Quedan fuera de esta pasada la ruta alternativa de la cripta y el cobro
repetido tras reiniciar.

Ejecución `d120bfd381064b4b878011e3ee3bcc6c`. Mapa Client ID
`b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`.
TSV `931022bd7a84629f6a8efd3041defdb71bdfe6f3dec331ae541f5fd73b56de38`.
Escenario `fanfare.lua` del Tester Bot.

[Guía de Fanfare para 8.60](https://tibia-wiki.com/8.60/en/quests/Fanfare_Quest)
