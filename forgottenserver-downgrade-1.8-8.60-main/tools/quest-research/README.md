# Investigación de quests con Astra

El [tester automatizado](astra-qa/README.md) reúne el inventario de todo el OTBM ClientID, el cálculo de rutas por zona y la verificación de interacciones en Astra. Bear Room y Present son el primer escenario compartido. Las herramientas descritas abajo sirven para observaciones puntuales y la revisión asistida de sus resultados.

La cuenta local de pruebas tiene diez Quest Scout. El perfil QuestResearch usa
el bot de Astra para observar diez puntos del mapa de Alkurius Compat Test en
TFS Mateuz 1.8. Una sola instancia de Astra rota los personajes para reducir
memoria. Las observaciones incluyen personaje, coordenada real, objeto
esperado, objetos visibles y estado. El perfil usa posiciones definidas en
research.py; no busca objetivos en MMORPG externos.

Desde esta carpeta:

```powershell
python research.py serve
python research.py status
python research.py pause
python research.py resume
python research.py correlate
python research.py summarize
```

El coordinador escucha solo en 127.0.0.1:8764. Pause detiene la asignación
de tareas nuevas; una inspección en curso puede terminar. Los resultados son
observaciones.jsonl, clasificacion.csv, cruce-mapa-servidor.csv y, si se
solicita, ollama-borrador.txt.
El resumen de Ollama se genera aparte y no puede emitir comandos.

Para operar un scout a mano, iniciar sesión en Alkurius Quest Test, seleccionar
el personaje y activar QuestResearch en el panel del bot. Astra copia los
perfiles nuevos desde modules/game_bot/default_configs al directorio de usuario.
Con el coordinador en ejecución, iniciar la rotación con
`powershell -File .\iniciar-astra.ps1` o `pwsh -File .\iniciar-astra.ps1`.
El lanzador restaura el módulo de inicio de sesión después de cargar el runner
en el proceso dedicado. La cuenta y su secreto son exclusivos de la instancia
local de pruebas.

Objeto visible significa que Astra recibió ese objeto en la posición esperada.
El recorrido inicial no usa palancas ni abre cofres.

La segunda fase se inicia con `python research.py serve --verify-rewards`
en lugar del coordinador normal. Solo permite los objetos de Black Knight y
Plate Armor con los scouts Four y Six, respectivamente. Los personajes
necesitan permiso de recogida e inventario. Se guardan los resultados en
`resultados/pruebas-recompensas`; el estado de entrega se basa en mensajes del
juego y la prueba de repetición ocurre en la misma sesión. Un recorrido
completo todavía debe verificar acceso, combate cuando corresponda y
persistencia tras reconectar.
