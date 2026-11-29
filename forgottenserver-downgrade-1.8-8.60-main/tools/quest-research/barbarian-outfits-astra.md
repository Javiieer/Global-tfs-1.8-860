# Barbarian Outfits · Northport

Bron inicia la misión de la peluca en `32366,31628,7`. Ajax está en
`32417,31583,7` y controla tanto la primera espera como la fabricación
del hacha. Los NPC y sus posiciones se cotejaron con el spawn de Mateuz.
[Guía de 8.60](https://tibia-wiki.com/8.60/en/quests/Barbarian_Outfits_Quest)

Se separó el diálogo de Fighting Spirit de la propuesta del hacha y
se verificó la etapa antes de aceptar cada encargo. Ajax reinicia la
primera espera de una hora si el jugador vuelve a saludarlo antes
del vencimiento. Al pedir el hacha consulta el plazo de dos horas
que se inició con la última entrega. Bron reconoce las frases de
la guía para la seda y el sudor, y restablece su saludo normal para
los demás jugadores.

La peluca concede el bit 2 y el hacha agrega el bit 1 para los outfits
143 y 147. El outfit base conserva su requisito Premium.
[Plan y evidencia en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/qa-transiciones/assets/qa/barbarian-outfits.md)

## Resultado en Astra

El mismo scout aceptó el encargo, recorrió a pie el camino entre Bron y
Ajax y completó ambas ramas. La visita anticipada reinició el plazo de
una hora. Bron recibió los materiales de la peluca y Ajax los del
hacha. El servidor guardó la espera de dos horas y rechazó entregar
el hacha antes. En QA se adelantó únicamente el vencimiento almacenado
del scout desconectado después de medir cada plazo. Los materiales se
prepararon en su mochila para probar el diálogo y su consumo.

Ajax entregó el hacha al vencer el plazo de QA y rechazó el segundo
intento. El cierre de la quest se verifica con la etapa 17, ambos
complementos en los outfits 143 y 147 y el logro Brutal Politeness.

Astra mostró Brutal Politeness durante la entrega. Tras reiniciar QA, MariaDB confirmó
la etapa 17, ambos complementos en las dos variantes del atuendo y
el consumo de todos los materiales.
