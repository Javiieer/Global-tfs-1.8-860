# Recorridos de quest con el bot de Astra

El perfil QuestResearch usa el bot integrado. El puente local asigna una quest y conserva los resultados en JSONL y CSV. La primera ruta automática cubre el tramo del sótano de Tom hasta la tabla suelta de Doublet en `32084,32181,8`. El explorador camina usando el mapa visible, usa la tabla y comprueba la entrega y el bloqueo del segundo cobro.

## Piloto

1. En la instancia aislada, coloca a **Quest Scout Seven** en el piso 8 del sótano de Tom, a entre una y doce casillas de la tabla. Usa un personaje que todavía pueda reclamar el premio para verificar ambos mensajes.
2. En la carpeta de QuestResearch del servidor, ejecuta `python research.py serve --walk-doublet` en el puerto local 8764. Si ya hay un puente de otra prueba en ese puerto, ciérralo antes.
3. Carga el perfil QuestResearch de Astra para ese personaje. El macro se activa al iniciar sesión en `Alkurius Compat Test`. Después de enviar la evidencia, el personaje cierra sesión desde su posición final.
4. Consulta `python research.py status --walk-doublet` y los archivos de `resultados/recorrido-doublet`. La fila conserva origen, destino, objetos visibles y resultado del cobro.

El piloto se detiene si el inicio queda fuera del radio, cambia de piso, tiene menos de 50% de vida, no encuentra ruta o no llega antes de que venza el tiempo. La bajada por la escalera, el recorrido desde el pueblo y el combate quedan pendientes. [Guía de Doublet para 8.60](https://tibia-wiki.com/8.60/en/quests/Doublet_Quest)

En la instancia aislada, Astra registró el tramo de `32083,32181,8` a `32084,32181,8`. Quest Scout Seven caminó una casilla, recibió el Doublet y el segundo intento fue rechazado. El inicio se preparó antes de la conexión. [Evidencia de Astra](resultados/recorrido-doublet/observaciones.jsonl)

## Doublet en Mateuz · 24 de noviembre de 2026

Se colocó a Admin Global en `32083,32181,8` antes de entrar en Astra.
En el sótano de Tom, se movió el barril que cubría la tabla suelta
en `32084,32181,8` (ActionID `5639`).

- El primer uso de la tabla entregó un Doublet (ID `3379`), visible en el
  equipo. Astra mostró `You have found doublet.`.
- El segundo uso mostró `You have already claimed this reward.`.
- Se devolvió el barril a su casilla al terminar.

La tabla y el premio coinciden con la [referencia de Doublet Quest en 8.60](https://tibia-wiki.com/8.60/en/quests/Doublet_Quest).

## Cómo ampliar la cobertura

- Registrar cada ruta como una secuencia de puntos verificados en NexaMap, con pasos explícitos para caminar, usar una escalera o palanca, hablar con un NPC y recoger la recompensa. Cada interacción debe tener una señal verificable, como un mensaje, cambio de piso, puerta abierta o ítem recibido.
- Empezar con Doublet y Studded Shield. Una vez probadas las escaleras y el diálogo, añadir Bear Room, Triangle Tower y Alawar por tramos. Reservar las quests de grupo para sesiones coordinadas.
- Guardar un reporte cuando encuentre un bloqueo o no pueda confirmar un paso. El análisis de Ollama en el puente puede resumir los fallos y priorizar qué revisar en NexaMap. Las rutas y sus condiciones se mantienen en scripts para que las pruebas se puedan repetir.
