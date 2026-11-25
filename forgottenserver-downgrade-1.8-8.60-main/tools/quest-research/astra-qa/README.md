# Tester de quests con Astra

El tester combina un inventario del OTBM ClientID con recorridos reproducibles
en una copia aislada de Mateuz. El escenario incluido enlaza Bear Room y
Present Quest con personajes de grupo 1.

| Archivo | Función |
| --- | --- |
| index_map.py | Lee todo el OTBM y exporta AID, UID, ClientID y coordenadas. Cuenta las apariciones de cada UID. |
| probe-map.lua | Exporta las casillas, obstáculos, escaleras y puntos de cuerda de una zona tal como los carga TFS. |
| plan_routes.py | Calcula recorridos en esa zona y escribe los puntos de paso para Astra. |
| runtime.lua | Ejecuta pasos en Astra y comprueba transiciones, diálogo, inventario y segundo cobro. |
| run.ps1 | Arranca el cliente de prueba con el escenario y restaura su módulo de inicio de sesión cuando se carga. |
| bear-present.lua y bear-present-routes.json | Definen las interacciones y coordenadas del escenario compartido. |
| prepare-bear-present.sql | Crea los dos personajes y su equipo en la base de pruebas. |
| bear-present-recheck.lua | Repite los cinco cofres después de reiniciar y comprueba que los cobros sigan guardados. |

## Inventario del mapa completo

Desde esta carpeta, con Python 3, ejecutar el comando con la ruta del OTBM
ClientID que se quiere auditar. El CSV permite ubicar y agrupar disparadores
antes de elegir qué recorridos probar.

```powershell
python .\index_map.py 'C:\ruta\OTMap-ClientID.otbm' '.\inventario-mapa.csv'
```

Para cruzar esos identificadores con los scripts y el datapack histórico, usar
el [auditor de quests 8.60](../../quest-audit/README.md). Correr primero el
inventario completo y usar Astra para confirmar las interacciones por zona.
El análisis del mapa identifica candidatos. El cliente verifica las entregas
mediante cambios en el inventario.

## Repetir Bear Room y Present

1. Usar una copia de TFS con su propia base, login en 127.0.0.1:7571 y juego en 127.0.0.1:7572. En la sesión de la base de pruebas, asignar la cuenta existente a `@qa_account_name` y ejecutar prepare-bear-present.sql. Arrancar TFS con el barro, la palanca y la puerta en su estado inicial. Usar personajes nuevos para comprobar los premios de cobro único.
2. Copiar probe-map.lua a data/scripts del TFS de prueba y lanzar ese servidor con la variable MATEUZ_MAP_QA_REGION=32075,32055,6:32194,32209,12. El servidor exporta quest-tiles.tsv en su directorio de trabajo.
3. Generar las rutas y ejecutar el escenario desde esta carpeta con una copia de Astra que tenga un APP_NAME distinto. El selector Alkurius Quest Test debe apuntar al login local de protocolo 860 y el nombre de mundo debe ser Alkurius Compat Test. Guarda el archivo con la contraseña de esa cuenta fuera del repositorio.

```powershell
python .\plan_routes.py 'C:\pruebas\quest-tiles.tsv' '.\bear-present-routes.json' 'C:\pruebas\bear-plan.lua'
.\run.ps1 -ClientCopy 'C:\pruebas\Astra' -Suite '.\bear-present.lua' -Routes 'C:\pruebas\bear-plan.lua' -Account 'cuenta_de_prueba' -PasswordFile 'C:\pruebas\cuenta.secret'
```

El lanzador devuelve el PID y la ruta del log. Usa la fila de PASS o FAIL de
cada personaje como veredicto. FINISHED indica que el cliente terminó la
lista de casos. Para ampliar el escenario, añade rutas y acciones comprobables
con followRoute, step, reward, greet y tell. Declara la apertura de obstáculos
en el JSON para los tramos posteriores a la palanca, la puerta o el objeto
que el escenario comprueba.

Usa la lista JSON `avoid` si el escenario modifica una casilla que se debe evitar después de la interacción, como el agujero que deja el pico al abrir el barro de Bear Room. Los tramos exportados solo contienen casillas de la región estudiada.

El [perfil de observación de Astra](../README.md) sirve para corroborar
objetos visibles y clasificar observaciones. El
[recorrido comprobado](../bear-room-y-present-astra.md) recoge la evidencia
de este escenario.

## Comprobar los cobros después de reiniciar

Conserva el mismo Rook Bear Walker y sus cobros guardados. Para acortar
esta prueba, sitúa ese personaje en 32149,32111,11 en la base de pruebas
cuando el servidor esté detenido. Reinicia TFS y repite el comando de
run.ps1 con -Suite .\bear-present-recheck.lua y el mismo plan. El caso usa
la llave guardada y verifica que cada cofre rechace otra entrega sin
cambiar el inventario.
